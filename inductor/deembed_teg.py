#!/usr/bin/env python3
"""Open-Short 2-Port De-embedding & RF Figure-of-Merit Extraction for Inductor TEG.

Applies standard Koolen (IEEE EDL 1991) Open-Short de-embedding to measured or simulated
2-port Touchstone (.s2p) files:
    Y_dut = [ (Y_meas - Y_open)^(-1) - (Y_short - Y_open)^(-1) ]^(-1)

Extracts differential (LC-VCO tank) and single-ended L(f), R(f), Q(f), f_SRF, symmetry error,
de-embedded .s2p, and a summary JSON + comparison plot.
"""
import argparse
import json
import math
import os
import sys

import numpy as np


def read_s2p(path: str):
    """Parse a 2-port Touchstone .s2p file (RI, MA, or DB format). Returns (freqs_Hz, S[N,2,2], z0)."""
    freqs = []
    s_rows = []
    unit_scale = 1e9
    fmt = "RI"
    z0 = 50.0

    with open(path) as f:
        for raw in f:
            line = raw.split("!")[0].strip()
            if not line:
                continue
            if line.startswith("#"):
                toks = line[1:].upper().split()
                for i, t in enumerate(toks):
                    if t == "HZ":
                        unit_scale = 1.0
                    elif t == "KHZ":
                        unit_scale = 1e3
                    elif t == "MHZ":
                        unit_scale = 1e6
                    elif t == "GHZ":
                        unit_scale = 1e9
                    elif t in ("RI", "MA", "DB"):
                        fmt = t
                    elif t == "R" and i + 1 < len(toks):
                        z0 = float(toks[i + 1])
                continue
            vals = [float(x) for x in line.split()]
            if len(vals) < 9:
                continue
            freqs.append(vals[0] * unit_scale)
            pairs = [(vals[1], vals[2]), (vals[3], vals[4]), (vals[5], vals[6]), (vals[7], vals[8])]
            c = []
            for a, b in pairs:
                if fmt == "RI":
                    c.append(a + 1j * b)
                elif fmt == "MA":
                    rad = math.radians(b)
                    c.append(a * (math.cos(rad) + 1j * math.sin(rad)))
                else:  # DB
                    mag = 10.0 ** (a / 20.0)
                    rad = math.radians(b)
                    c.append(mag * (math.cos(rad) + 1j * math.sin(rad)))
            s_rows.append([[c[0], c[2]], [c[1], c[3]]])  # S11, S12 / S21, S22

    return np.asarray(freqs, dtype=float), np.asarray(s_rows, dtype=complex), z0


def write_s2p(path: str, freqs_hz: np.ndarray, S: np.ndarray, z0: float = 50.0, comment: str = ""):
    """Write 2-port Touchstone .s2p in GHz RI format."""
    with open(path, "w") as f:
        if comment:
            f.write(f"! {comment}\n")
        f.write(f"# GHz S RI R {z0:.1f}\n")
        for i, fr in enumerate(freqs_hz):
            s11, s12, s21, s22 = S[i, 0, 0], S[i, 0, 1], S[i, 1, 0], S[i, 1, 1]
            f.write(
                f"{fr*1e-9:.6f} {s11.real:.8e} {s11.imag:.8e} "
                f"{s21.real:.8e} {s21.imag:.8e} "
                f"{s12.real:.8e} {s12.imag:.8e} "
                f"{s22.real:.8e} {s22.imag:.8e}\n"
            )


def s_to_y(S: np.ndarray, z0: float = 50.0) -> np.ndarray:
    """Convert S[N,2,2] to Y[N,2,2]."""
    I = np.eye(2, dtype=complex)[None, :, :]
    Y = np.empty_like(S)
    for k in range(S.shape[0]):
        Y[k] = (1.0 / z0) * np.linalg.solve(I[0] + S[k], I[0] - S[k])
    return Y


def y_to_s(Y: np.ndarray, z0: float = 50.0) -> np.ndarray:
    """Convert Y[N,2,2] to S[N,2,2]."""
    I = np.eye(2, dtype=complex)
    S = np.empty_like(Y)
    for k in range(Y.shape[0]):
        S[k] = np.linalg.solve(I + z0 * Y[k], I - z0 * Y[k])
    return S


def y_to_z(Y: np.ndarray) -> np.ndarray:
    Z = np.empty_like(Y)
    for k in range(Y.shape[0]):
        Z[k] = np.linalg.inv(Y[k])
    return Z


def deembed_open_short(S_meas: np.ndarray, S_open: np.ndarray, S_short: np.ndarray = None, z0: float = 50.0):
    """Apply Koolen Open-Short (or Open-only if S_short is None) de-embedding.

    Uses the algebraically equivalent, singularity-free S-matrix formulation:
        S_dut = (I - Y_mo * Z_ser + z0 * Y_mo)^(-1) * (I - Y_mo * Z_ser - z0 * Y_mo)
    where Y_mo = Y_meas - Y_open and Z_ser = (Y_short - Y_open)^(-1).
    This avoids inverting Y_mo or Z_dut, remaining exact even for an ideal floating THRU
    (where Y_mo is singular and Z_dut -> 0 -> S_dut = [[0, 1], [1, 0]]).
    Returns (S_dut, Y_dut, Z_dut) (Y_dut/Z_dut may be None-safe fallback only if singular).
    """
    Y_m = s_to_y(S_meas, z0)
    Y_o = s_to_y(S_open, z0)
    Y_mo = Y_m - Y_o
    I2 = np.eye(2, dtype=complex)

    if S_short is None:
        S_dut = y_to_s(Y_mo, z0)
        Y_dut = Y_mo
    else:
        Y_s = s_to_y(S_short, z0)
        Y_so = Y_s - Y_o
        S_dut = np.empty_like(S_meas)
        for k in range(S_meas.shape[0]):
            Z_ser = np.linalg.inv(Y_so[k])
            M = I2 - Y_mo[k] @ Z_ser
            S_dut[k] = np.linalg.solve(M + z0 * Y_mo[k], M - z0 * Y_mo[k])
        # Compute Y_dut when non-singular (e.g. inductors); fall back cleanly for ideal THRU
        Y_dut = np.empty_like(Y_m)
        for k in range(S_meas.shape[0]):
            try:
                Y_dut[k] = (1.0 / z0) * np.linalg.solve(I2 + S_dut[k], I2 - S_dut[k])
            except np.linalg.LinAlgError:
                Y_dut[k] = np.full((2, 2), np.nan + 0j)

    Z_dut = np.empty_like(Y_dut)
    for k in range(S_meas.shape[0]):
        try:
            Z_dut[k] = z0 * np.linalg.solve(I2 - S_dut[k], I2 + S_dut[k])
        except np.linalg.LinAlgError:
            Z_dut[k] = np.full((2, 2), np.nan + 0j)
    return S_dut, Y_dut, Z_dut


def extract_inductor_metrics(freqs_hz: np.ndarray, S: np.ndarray, Y: np.ndarray, Z: np.ndarray,
                             f_target_ghz: float = 3.143, z0: float = 50.0):
    """Extract differential & single-ended L(f), R(f), Q(f), f_SRF, and symmetry metrics.

    Computes Z_diff via mixed-mode differential S-parameters (exact for any symmetric 2-port
    and well-conditioned even if common-mode shunt-to-GND admittance -> 0), falling back to
    full Z11+Z22-Z12-Z21 when asymmetric and well-conditioned.
    """
    w = 2.0 * np.pi * freqs_hz
    S_dd = 0.5 * (S[:, 0, 0] - S[:, 0, 1] - S[:, 1, 0] + S[:, 1, 1])
    S_cc = 0.5 * (S[:, 0, 0] + S[:, 0, 1] + S[:, 1, 0] + S[:, 1, 1])
    S_dc = 0.5 * (S[:, 0, 0] + S[:, 0, 1] - S[:, 1, 0] - S[:, 1, 1])
    S_cd = 0.5 * (S[:, 0, 0] - S[:, 0, 1] + S[:, 1, 0] - S[:, 1, 1])
    # Exact differential reflection Gamma_d under I_c = 0: S_dd + S_dc*S_cd/(1 - S_cc)
    denom_cc = 1.0 - S_cc
    corr = np.where(np.abs(denom_cc) > 1e-8, (S_dc * S_cd) / np.where(np.abs(denom_cc) > 1e-8, denom_cc, 1.0), 0.0)
    gamma_d = S_dd + corr
    Z_diff = 2.0 * z0 * (1.0 + gamma_d) / np.where(np.abs(1.0 - gamma_d) > 1e-12, 1.0 - gamma_d, 1e-12)
    L_diff_nh = (Z_diff.imag / w) * 1e9
    R_diff = Z_diff.real
    Q_diff = Z_diff.imag / np.maximum(np.abs(R_diff), 1e-12)

    # Single-ended (port 2 grounded -> 1/Y11)
    Z_se = 1.0 / Y[:, 0, 0]
    L_se_nh = (Z_se.imag / w) * 1e9
    Q_se = Z_se.imag / np.maximum(np.abs(Z_se.real), 1e-12)

    # Differential SRF (first positive-to-negative crossing of Im(Z_diff))
    f_srf_ghz = None
    for k in range(1, len(freqs_hz)):
        if Z_diff[k - 1].imag > 0 and Z_diff[k].imag <= 0:
            frac = Z_diff[k - 1].imag / (Z_diff[k - 1].imag - Z_diff[k].imag)
            f_srf_ghz = float((freqs_hz[k - 1] + frac * (freqs_hz[k] - freqs_hz[k - 1])) * 1e-9)
            break

    idx_t = int(np.argmin(np.abs(freqs_hz * 1e-9 - f_target_ghz)))
    idx_l1 = int(np.argmin(np.abs(freqs_hz * 1e-9 - 1.575)))
    # Peak Q below SRF
    valid = (Z_diff.imag > 0) & (freqs_hz >= 0.5e9)
    if np.any(valid):
        q_valid = np.where(valid, Q_diff, -1e9)
        iq_pk = int(np.argmax(q_valid))
        q_peak = float(Q_diff[iq_pk])
        f_qpeak_ghz = float(freqs_hz[iq_pk] * 1e-9)
    else:
        q_peak, f_qpeak_ghz = 0.0, 0.0

    sym_err_db = float(20.0 * np.log10(np.max(np.abs(S[:, 0, 0] - S[:, 1, 1])) + 1e-12))
    recip_err_db = float(20.0 * np.log10(np.max(np.abs(S[:, 0, 1] - S[:, 1, 0])) + 1e-12))

    return {
        "f_target_GHz": round(float(freqs_hz[idx_t] * 1e-9), 4),
        "L_diff_target_nH": round(float(L_diff_nh[idx_t]), 4),
        "R_diff_target_ohm": round(float(R_diff[idx_t]), 3),
        "Q_diff_target": round(float(Q_diff[idx_t]), 3),
        "L_diff_1p575G_nH": round(float(L_diff_nh[idx_l1]), 4),
        "R_diff_1p575G_ohm": round(float(R_diff[idx_l1]), 3),
        "Q_diff_1p575G": round(float(Q_diff[idx_l1]), 3),
        "Q_diff_peak": round(q_peak, 3),
        "f_Qpeak_GHz": round(f_qpeak_ghz, 3),
        "f_SRF_diff_GHz": round(f_srf_ghz, 3) if f_srf_ghz else None,
        "max_S11_S22_sym_err_dB": round(sym_err_db, 2),
        "max_S12_S21_recip_err_dB": round(recip_err_db, 2),
    }


def verify_thru_deembed(freqs_hz: np.ndarray, S_thru: np.ndarray, S_open: np.ndarray,
                        S_short: np.ndarray = None, z0: float = 50.0, f_target_ghz: float = 3.143):
    """Verify Open-Short de-embedding accuracy on a THRU standard (Textbook Ch. 19 criterion):
    An ideal de-embedded THRU has S11 = S22 -> 0 (-inf dB) and S21 = S12 -> 1 (0 dB, 0 deg)."""
    S_de, Y_de, Z_de = deembed_open_short(S_thru, S_open, S_short, z0)
    idx_t = int(np.argmin(np.abs(freqs_hz * 1e-9 - f_target_ghz)))
    s11_db = 20.0 * np.log10(np.maximum(np.abs(S_de[:, 0, 0]), 1e-12))
    s22_db = 20.0 * np.log10(np.maximum(np.abs(S_de[:, 1, 1]), 1e-12))
    s21_db = 20.0 * np.log10(np.maximum(np.abs(S_de[:, 1, 0]), 1e-12))
    s21_deg = np.degrees(np.angle(S_de[:, 1, 0]))
    vec_err = np.abs(S_de[:, 1, 0] - 1.0)
    return S_de, {
        "mode": "thru_verification",
        "f_target_GHz": round(float(freqs_hz[idx_t] * 1e-9), 4),
        "S11_target_dB": round(float(s11_db[idx_t]), 2),
        "S22_target_dB": round(float(s22_db[idx_t]), 2),
        "S21_target_dB": round(float(s21_db[idx_t]), 4),
        "S21_phase_target_deg": round(float(s21_deg[idx_t]), 3),
        "max_S11_dB": round(float(np.max(s11_db)), 2),
        "max_S22_dB": round(float(np.max(s22_db)), 2),
        "max_S21_vec_err": round(float(np.max(vec_err)), 5),
        "pass_target_20dB_RL_0p2dB_IL": bool(
            s11_db[idx_t] < -20.0 and s22_db[idx_t] < -20.0 and abs(s21_db[idx_t]) < 0.2
        ),
    }


def main():
    p = argparse.ArgumentParser(description="Open-Short De-embedding & THRU Verification for GF180MCU Inductor TEG")
    p.add_argument("--dut", default=None, help="Measured/simulated DUT .s2p file")
    p.add_argument("--thru", default=None, help="Measured/simulated CAL_THRU .s2p file (verifies S11/S22->0, S21->1)")
    p.add_argument("--open", required=True, help="Measured/simulated CAL_OPEN .s2p file")
    p.add_argument("--short", default=None, help="Measured/simulated CAL_SHORT .s2p file (optional)")
    p.add_argument("--f-target", type=float, default=3.143, help="Target LC-VCO frequency in GHz")
    p.add_argument("--out-prefix", default=None, help="Output prefix for de-embedded .s2p and .json")
    args = p.parse_args()

    if not args.dut and not args.thru:
        p.error("Provide at least one of --dut or --thru")

    f_o, S_o, z0 = read_s2p(args.open)
    S_s = None
    if args.short:
        f_s, S_s, _ = read_s2p(args.short)
        if len(f_o) != len(f_s) or not np.allclose(f_o, f_s, rtol=1e-4):
            raise ValueError("Frequency grids of --open and --short .s2p files do not match!")

    if args.thru:
        f_t, S_t, _ = read_s2p(args.thru)
        if len(f_t) != len(f_o) or not np.allclose(f_t, f_o, rtol=1e-4):
            raise ValueError("Frequency grids of --thru and --open .s2p files do not match!")
        S_th_de, th_metrics = verify_thru_deembed(f_t, S_t, S_o, S_s, z0, args.f_target)
        th_prefix = (args.out_prefix + "_thru") if (args.out_prefix and args.dut) else (
            args.out_prefix or (os.path.splitext(args.thru)[0] + "_deembed")
        )
        write_s2p(th_prefix + ".s2p", f_t, S_th_de, z0, comment=f"Open-Short de-embedded THRU from {os.path.basename(args.thru)}")
        with open(th_prefix + "_metrics.json", "w") as jf:
            json.dump(th_metrics, jf, indent=2)
        print("[THRU VERIFICATION]")
        print(json.dumps(th_metrics, indent=2))

    if args.dut:
        f_d, S_d, z0_d = read_s2p(args.dut)
        if len(f_d) != len(f_o) or not np.allclose(f_d, f_o, rtol=1e-4):
            raise ValueError("Frequency grids of --dut and --open .s2p files do not match!")
        S_de, Y_de, Z_de = deembed_open_short(S_d, S_o, S_s, z0_d)
        metrics = extract_inductor_metrics(f_d, S_de, Y_de, Z_de, args.f_target)

        out_prefix = args.out_prefix or (os.path.splitext(args.dut)[0] + "_deembed")
        write_s2p(out_prefix + ".s2p", f_d, S_de, z0_d, comment=f"Open-Short de-embedded from {os.path.basename(args.dut)}")
        with open(out_prefix + "_metrics.json", "w") as jf:
            json.dump(metrics, jf, indent=2)
        print("[DUT DE-EMBEDDED]")
        print(json.dumps(metrics, indent=2))


if __name__ == "__main__":
    main()

# 🧃 Universal Single-Use Juice Concentrate Cap

A universal, single-use beverage concentrate cap designed to convert any standard Indian water bottle (28 mm PCO) into a flavored drink by simply screwing the cap on.

When tightened, the cap automatically pierces a sealed concentrate chamber, releasing fruit concentrate into the bottle.

---

## 🚀 Concept Overview

This project implements a low-cost, mass-market beverage delivery system optimized for India:

- No custom bottles required
- Works with both 500 ml and 1 L bottles
- Single-use and tamper-evident
- Designed for ₹5 / ₹10 retail SKUs
- Injection-mold friendly design

---

## 🧠 How It Works

1. Bottle is pre-filled with water
2. User screws the cap onto the bottle
3. Internal piercing spike punctures the sealed membrane
4. Concentrate flows into the bottle
5. User shakes the bottle and consumes

No valves, no buttons, no instructions required.

---

## 📐 Design Specifications

### General
- Units: millimeters (mm)
- Tolerance target: ±0.05 mm
- Material: Food-grade Polypropylene (PP)
- Shrinkage compensation: 1.5%
- Surface finish target: SPI-B2

---

### Bottle Compatibility
- Thread standard: 28 mm PCO
- Compatible with most Indian bottled water brands

---

### Key Dimensions

| Feature | Value |
|------|------|
| Outer diameter | 33.0 mm |
| Total height | 23.0 mm |
| Wall thickness | 0.8 mm |
| Concentrate volume | ~6.5 ml |
| Chamber diameter | 20.0 mm |
| Chamber depth | 9.0 mm |

---

### Piercing Mechanism

| Parameter | Value |
|--------|------|
| Spike base diameter | 2.8 mm |
| Spike height | 3.8 mm |
| Tip angle | 28° |
| Tip radius | 0.2 mm |
| Base fillet | 0.6 mm |

Designed to puncture aluminium or laminate membranes cleanly without generating debris.

---

### Gasket System (Universal Fit)

| Parameter | Value |
|--------|------|
| Groove inner diameter | 26.5 mm |
| Groove width | 1.8 mm |
| Groove depth | 1.2 mm |
| Gasket material | Silicone / TPE (Shore A 50–60) |

Ensures leak-free fit across bottle neck height variations.

---

### Tamper-Evident System

| Feature | Specification |
|------|--------------|
| Ring height | 3.0 mm |
| Ring wall thickness | 0.9 mm |
| Break bridges | 8 |
| Bridge size | 0.35 mm × 0.6 mm |

Ring breaks audibly on first use and cannot be reattached.

---

## 🧩 Repository Structure

/
├── universal_juice_cap.scad
├── README.md
└── exports/
├── STL/
└── STEP/


---

## 🛠️ CAD & Tooling Notes

- The OpenSCAD model is parametric and STL-ready
- Suitable for prototyping, fit testing, costing, and early vendor discussions
- Final injection mold design must be completed in:
  - FreeCAD
  - Fusion 360
  - SolidWorks

Limitations of OpenSCAD:
- Draft angles are approximated
- Fillets are simulated
- Certified PCO thread profiles must be finalized in CAD

---

## 🖨️ 3D Printing (Prototype Use)

- Printer: Creality Ender-3
- Material: PLA or PETG
- Orientation: Upright (cap opening facing down)
- Supports: Not required

3D printed parts are for validation only and not intended for food use.

---

## 🏭 Manufacturing Intent

- Process: Injection molding
- Mold type: 2-plate
- Steel: P20
- Target unit cost: ≤ ₹3 (at 1 lakh units)
- Target retail price: ₹5 / ₹10

Design is optimized for scale-up to multi-cavity molds.

---

## 📜 Regulatory (India)

Intended compliance:
- FSSAI (fruit-based beverage concentrate)
- Food-grade plastic migration testing
- Shelf-life target: 9–12 months (sealed)

---

## ⚠️ Disclaimer

This design is provided for educational, prototyping, and development purposes only.

Final production use requires professional CAD validation, mold-flow analysis, food safety testing, and regulatory approvals.

---

## 🤝 Contributing

Contributions are welcome:
- CAD improvements
- Thread optimization
- Mold-friendly fillet and draft enhancements
- Cost reduction ideas

Please open an issue or submit a pull request.

---

## 📬 Maintainer

Maintained by **Aloy Aditya Sen**  
Focus: Affordable beverage innovation for mass markets

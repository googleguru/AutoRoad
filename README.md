<div align="center">
  <img src="https://socialify.git.ci/googleguru/AutoRoad/image?description=1&font=Inter&name=1&pattern=Circuit+Board&theme=Dark" alt="AutoRoads Hero" />
  
  # 🛣️ AutoRoads: OpenROAD AI Assistant
  
  **An automated EDA (Electronic Design Automation) flow execution engine paired with an AI RAG (Retrieval Augmented Generation) system.**
  
  [![OpenROAD](https://img.shields.io/badge/OpenROAD-Flow-0052cc?style=for-the-badge&logo=opsgenie&logoColor=white)](#)
  [![FastAPI](https://img.shields.io/badge/FastAPI-Backend-009688?style=for-the-badge&logo=fastapi&logoColor=white)](#)
  [![WSL](https://img.shields.io/badge/WSL-Ubuntu_24.04-E95420?style=for-the-badge&logo=ubuntu&logoColor=white)](#)
  
  ---
</div>

## 🤖 The AI Assistant (Web & CLI)

The project features a full Python backend that interacts with OpenROAD documentation and generates Tcl snippets automatically.

### Server & Single-Run CLI

```bash
# Start the FastAPI Web Server (Available at localhost:8000)
python run.py

# Single-Run Mode: Ask a terminal question directly
python run.py "How do I define a floorplan in OpenROAD?"

# Explanation Mode: Analyze and optimize a Tcl script
python run.py --run snippet.tcl
```

---

## 🎨 Design Execution (The "Visual" Flows)

Run full **RTL-to-GDSII** pipelines and launch the OpenROAD GUI effortlessly using WSL. It automatically handles placements, floorplanning, CTS, and detailed routing.

### 🚀 TinyRocket (SoC View)
*A full RISC-V SoC with integrated SRAM macros and standard cells.*

The `setup_and_run.sh` script automatically:
1. Loads the libraries and reads the synthesized `.v` netlist
2. Executes the full layout flow (Floorplan → Place → CTS → Route)
3. Opens the OpenROAD GUI with the loaded design, including **Liberty (.lib)** files so you can view power and congestion **heatmaps**.

**Run the TinyRocket layout flow:**
```bash
wsl bash designs/gcd/setup_and_run.sh
```

**What the flow code looks like (Tcl Snapshot):**
```tcl
# ── 3. Apply timing constraints ──────────────────────────────
read_sdc /tmp/tinyrocket_simple.sdc

# ── 4. Floorplan ─────────────────────────────────────────────
initialize_floorplan \
    -die_area  {0 0 500 500} \
    -core_area {10 10 490 490} \
    -site      FreePDK45_38x28_10R_NP_162NW_34O

# ── 8. Power Distribution Network (PDN) ──────────────────────
add_global_connection -defer_connection -net {VSS} -inst_pattern {.*} -pin_pattern {^VSSE$} -ground
global_connect
pdngen
```

---

## ⚙️ Backend & API
For developers looking to integrate the OpenROAD flow into other applications via REST.

| Module | Description |
| :--- | :--- |
| <kbd>backend/openroad_flow.py</kbd> | Core module bridging "Single-Run" logic (Tcl generation → Subprocess → Log Parsing). |
| <kbd>backend/main.py</kbd> | FastAPI entry point, exposing `/api/run-flow` endpoint. |
| <kbd>test_run.py</kbd> | Standalone script verifying the API talks to the OpenROAD engine correctly. |

---

## 🛠️ Environment Requirements
- **WSL (Ubuntu 22.04 / 24.04)**: Required for executing the compiled OpenROAD binary.
- **X-Server**: `VcXsrv`, `GWSL`, or `Xming` MUST be running on Windows for the GUI to appear. We set `DISPLAY=:0` automatically.
- **Python Dependencies**: Found in `requirements.txt` (or handled gracefully by `run.py`).

### OpenROAD Installation Snapshot (Ubuntu 24.04 WSL)
If you don't have OpenROAD installed natively in WSL, you can install the pre-built `26Q1` `.deb` binary. You'll need `libpython3.10` and `libyaml-cpp0.7` which aren't default in Ubuntu 24.04. Our companion script fixes this:

```bash
# 1. Provide Ubuntu 22.04 dependencies to Ubuntu 24.04
sudo add-apt-repository -y ppa:deadsnakes/ppa
sudo apt-get install -y libpython3.10 libyaml-cpp-dev

# 2. Link legacy YAML library
sudo ln -sf /usr/lib/x86_64-linux-gnu/libyaml-cpp.so.0.8 /usr/lib/x86_64-linux-gnu/libyaml-cpp.so.0.7

# 3. Install OpenROAD
sudo dpkg -i /tmp/openroad.deb
```
### To get the Single Run code of CHIP GUI with heat maps 
```bash
wsl bash designs/gcd/setup_and_run.sh
```

### 🖼️ Output Snapshots

**Base Routing Layout**
<img src="./assets/base_layout.png" width="900" alt="Base Chip Layout">

**Dynamic Density & IR Drop Heatmaps Overlay**
<img src="./assets/heatmap_layout.png" width="900" alt="Heatmap Overlay">

---

## Author & Research Attribution

- **Researcher:** **Dr. Pavithra Guru R** (Dr. R. Pavithra Guru), Assistant Professor, Department of Computing Technologies, **SRM Institute of Science and Technology (SRMIST)**, Kattankulathur, Chennai, Tamil Nadu, India
- **Domain:** VLSI Physical Design Research (India & Tamil Nadu) — Circuit Partitioning, Floorplanning, Placement, Clock-Tree & Timing Optimization, Yield Modeling, and ML/QML for EDA
- **Research Hub & Publications:** https://pavithraguru.vercel.app/vlsi-physical-design-research-india-tamil-nadu/
- **Portfolio:** https://pavithraguru.vercel.app/ | **ORCID:** [0000-0003-2403-1728](https://orcid.org/0000-0003-2403-1728) | **Google Scholar:** [Profile](https://scholar.google.com/citations?user=0v-KulYAAAAJ&hl=en) | **SRMIST:** [Faculty Profile](https://www.srmist.edu.in/faculty/dr-pavithra-guru/)

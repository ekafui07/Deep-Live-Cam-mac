# Deep-Live-Cam

Swap a face in photos, videos or a live webcam using a single face photo.

This is a modified copy of [hacksider/Deep-Live-Cam](https://github.com/hacksider/Deep-Live-Cam) with a Mac app build and a simpler setup guide. For the feature list, command options and news, see the original project. Please don't report problems with this copy there.

**Use it responsibly:** get consent before using a real person's face, and label the results as deepfakes when you share them.

## Setup Guide

You don't need coding experience. Choose your computer, then do every step in order.

| Your computer | Follow |
| --- | --- |
| Mac | [Mac: build and install the app](#mac-build-and-install-the-app) |
| Windows | [Windows](#windows) |
| Ubuntu Linux | [Ubuntu](#ubuntu) |

### Before you start

**You need:**

- An internet connection and about 15 GB of free disk space (more for NVIDIA graphics cards)
- Permission to install software on the computer
- A clear, front-facing photo of one face, used with that person's consent
- A webcam, only if you want to use Live mode

**How to enter commands:** copy one grey box at a time, paste it into the terminal and press **Enter**. Wait until it finishes before you paste the next one. If a command shows an error, stop and check [Troubleshooting](#troubleshooting).

**Passwords:** when a terminal asks for your password, nothing appears as you type. That is normal. Type it and press **Enter**.

**Models:** these are the AI files that do the face swap. They download automatically from Hugging Face (about 900 MB), so you don't need an account or to find them yourself. See [Models](#models) for details.

### Get the project files

1. At the top of this repository's GitHub page, check that the branch button shows the branch that contains this guide.
2. Click the green **Code** button, then **Download ZIP**.
3. Open your Downloads folder and extract the ZIP. On a Mac, double-click it. On Windows, right-click it and choose **Extract All**.
4. Open the extracted folder until you can see a file named `run.py`. This is the **project folder**. Keep it somewhere permanent, such as your home folder.

### Mac: build and install the app

This creates a normal Mac app and a `.dmg` installer. You need **macOS 14 or later**; check under **Apple menu > About This Mac**. That window also shows your chip: "Apple M1" or any later M chip is *Apple Silicon*, and anything that says Intel is *Intel*.

**1. Open Terminal.** Press **Command + Space**, type `Terminal` and press **Enter**.

**2. Install Apple's command line tools.** Click **Install** in the window that appears and wait for it to finish. If it says they are already installed, continue.

```bash
xcode-select --install
```

**3. Install [Homebrew](https://brew.sh)**, which installs the other tools.

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

When it finishes, it may show a **Next steps** section. Copy and run the commands listed there, then close Terminal and open it again.

**4. Install Python and FFmpeg.**

Apple Silicon:

```bash
brew install python@3.14 ffmpeg
```

Intel:

```bash
brew install python@3.13 ffmpeg
```

**5. Go to the project folder.** Type `cd` and a space, drag the project folder from Finder into the Terminal window, then press **Enter**. To check that you are in the right place, run:

```bash
ls run.py
```

It should print `run.py`. If it says "No such file", repeat this step with the folder that contains `run.py`.

**6. Build the app.** This downloads several gigabytes and can take a while. Keep Terminal open until you see a line starting with `Done:`.

```bash
bash packaging/macos/build_dmg.sh
```

**7. Open the installer**, then drag **Deep-Live-Cam** onto **Applications**.

```bash
open dist/Deep-Live-Cam.dmg
```

**8. Start the app.** Open **Applications** and double-click **Deep-Live-Cam**. The first start can be slow.

**9. Allow the camera.** The first time you click **Live**, macOS asks for camera access. Click **Allow**, then click **Live** again.

Now go to [How to use it](#how-to-use-it).

Good to know:

- Keep Homebrew's FFmpeg installed, because the app uses it.
- Build the app on the Mac that will use it. It is not signed by a registered Apple developer, so other Macs will block it at first.
- Models and settings are stored in `~/Library/Application Support/Deep-Live-Cam`, and face detection models in `~/.insightface`.
- To update, download the new project files and repeat steps 5 to 8. macOS may ask for camera access again.
- To uninstall, delete the app from Applications and delete those two folders.

### Windows

These steps are for Windows 10 or 11 and use Python 3.13, which works with every graphics card option below.

**1. Open PowerShell.** Click **Start**, type `PowerShell` and press **Enter**.

**2. Install Python.**

```powershell
winget install -e --id Python.Python.3.13
```

**3. Install FFmpeg.**

```powershell
winget install -e --id Gyan.FFmpeg
```

**4. Install the C++ build tools.** This is a large download. Click **Yes** if Windows asks for permission.

```powershell
winget install -e --id Microsoft.VisualStudio.2022.BuildTools --override "--passive --wait --add Microsoft.VisualStudio.Workload.VCTools --includeRecommended"
```

**5. Restart the computer** so Windows can find the new tools.

**6. Open PowerShell in the project folder.** Open the project folder in File Explorer, click the address bar, type `powershell` and press **Enter**. Then check the tools:

```powershell
py -3.13 --version
```

```powershell
ffmpeg -version
```

Each should print a version number.

**7. Create a private Python environment** in the project folder.

```powershell
py -3.13 -m venv venv
```

**8. Install the app's packages.** This can take several minutes.

```powershell
venv\Scripts\python.exe -m pip install -r requirements.txt
```

**9. Start the app.** The first start downloads a 554 MB model before the window appears. The PowerShell window shows the progress.

```powershell
venv\Scripts\python.exe run.py
```

Next time, you only need to open PowerShell in the project folder and repeat step 9. For more speed, see [Use your graphics card](#use-your-graphics-card-optional). Otherwise, go to [How to use it](#how-to-use-it).

### Ubuntu

You need **Ubuntu 24.04 or later**, because older versions include a Python version that is too old.

**1. Open Terminal** with **Ctrl + Alt + T**.

**2. Install the required tools.**

```bash
sudo apt update
```

```bash
sudo apt install -y python3-venv python3-dev build-essential ffmpeg libgl1 libegl1 libglib2.0-0 libxcb-cursor0 libxkbcommon-x11-0
```

**3. Check the Python version.** It must be between 3.11 and 3.14.

```bash
python3 --version
```

**4. Go to the project folder.** Type `cd` and a space, drag the project folder into the Terminal window, then press **Enter**. This should print `run.py`:

```bash
ls run.py
```

**5. Create a private Python environment.**

```bash
python3 -m venv venv
```

**6. Install the app's packages.** This can take several minutes.

```bash
venv/bin/python -m pip install -r requirements.txt
```

**7. Start the app.** The first start downloads a 554 MB model before the window appears. The terminal shows the progress.

```bash
venv/bin/python run.py
```

Next time, you only need steps 4 and 7.

If you use Ubuntu inside Windows (WSL), webcams are not available by default. Use the [Windows](#windows) steps if you want Live mode.

### How to use it

**Photos and videos**

1. Click **Select a face** and choose the face photo.
2. Choose the target photo or video.
3. Click **Preview** to check the result.
4. Click **Start**, choose where to save the result and wait for it to finish.

**Live webcam**

1. Click **Select a face** and choose the face photo.
2. Choose your camera under **Live Settings**.
3. Click **Live**. The first time, the face detection models also download (about 340 MB), so wait for the preview to appear.
4. To stream it, capture the preview window with a program such as [OBS](https://obsproject.com).

### Use your graphics card (optional)

Macs use Apple's CoreML automatically, so skip this section. On other computers, make sure the app works first, then follow **one** option below. On Ubuntu, replace `venv\Scripts\python.exe` with `venv/bin/python`.

<details>
<summary><strong>NVIDIA RTX 30, 40 or 50 series</strong></summary>

Install the latest [NVIDIA driver](https://www.nvidia.com/drivers) (it must support CUDA 13.2), restart, then run:

```powershell
venv\Scripts\python.exe -m pip install -r requirements-cuda.txt
```

Check that your card is found. This should print `True`:

```powershell
venv\Scripts\python.exe -c "import torch; print(torch.cuda.is_available())"
```

Start the app with:

```powershell
venv\Scripts\python.exe run.py --execution-provider cuda
```

</details>

<details>
<summary><strong>NVIDIA RTX 20 or GTX 16 series</strong></summary>

Install the latest [NVIDIA driver](https://www.nvidia.com/drivers), restart, then run:

```powershell
venv\Scripts\python.exe -m pip install onnxruntime-gpu==1.26.0
```

```powershell
venv\Scripts\python.exe -m pip install torch torchvision --index-url https://download.pytorch.org/whl/cu128
```

Start the app with:

```powershell
venv\Scripts\python.exe run.py --execution-provider cuda
```

</details>

<details>
<summary><strong>AMD or other graphics cards on Windows (DirectML)</strong></summary>

This needs Python 3.13 or earlier, as used in the Windows steps.

```powershell
venv\Scripts\python.exe -m pip uninstall -y onnxruntime onnxruntime-gpu
```

```powershell
venv\Scripts\python.exe -m pip install onnxruntime-directml==1.21.0
```

Start the app with:

```powershell
venv\Scripts\python.exe run.py --execution-provider dml
```

</details>

<details>
<summary><strong>Intel (OpenVINO)</strong></summary>

This needs Python 3.11 to 3.13.

```powershell
venv\Scripts\python.exe -m pip uninstall -y onnxruntime onnxruntime-gpu
```

```powershell
venv\Scripts\python.exe -m pip install onnxruntime-openvino==1.21.0
```

Start the app with:

```powershell
venv\Scripts\python.exe run.py --execution-provider openvino
```

Newer versions of `onnxruntime-openvino` must be installed with the matching `openvino` version. See the [OpenVINO requirements](https://onnxruntime.ai/docs/execution-providers/OpenVINO-ExecutionProvider.html#requirements).

</details>

### Troubleshooting

| Problem | What to do |
| --- | --- |
| `No such file or directory` for `run.py`, `requirements.txt` or `packaging` | The terminal is in the wrong folder. Go to the folder that contains `run.py`. |
| `brew: command not found` | Run the **Next steps** commands that Homebrew showed after installing, then reopen Terminal. |
| `ffmpeg is not installed`, or the Mac app closes straight away | Install FFmpeg using the steps for your computer, then restart the app. |
| `insightface` fails to install | The C++ tools are missing. Mac: repeat step 2. Windows: repeat step 4 and restart. Ubuntu: repeat step 2. Then repeat the package install or Mac build step. |
| Mac: `'cmath' file not found` | Run `sudo xcode-select --switch /Library/Developer/CommandLineTools`, then build again. |
| No window appears on the first start | On Windows and Ubuntu, a model is probably still downloading. Check the progress in the terminal. |
| A model download fails | Check your internet connection and run the same command again. It continues where it stopped. |
| A model still won't download | Download [inswapper_128.onnx](https://huggingface.co/hacksider/deep-live-cam/resolve/main/inswapper_128.onnx) yourself and follow [Models](#models) to put it in the right folder. |
| `Failed to start camera` | Close other apps that use the camera, choose another camera and try again. Mac: also check **System Settings > Privacy & Security > Camera**. |
| `Camera index out of range` | No camera was found at that position. This is harmless if you only use photos and videos. |
| Using `--nsfw-filter` causes an error | The filter needs PyTorch. See [Content filter](#content-filter). |
| The app is slow | Close other programs, choose a lower **Resolution**, or [use your graphics card](#use-your-graphics-card-optional). |
| Something else is broken on Windows or Ubuntu | Delete only the `venv` folder inside the project folder, then repeat the steps from "Create a private Python environment". |
| Something else is broken on a Mac | Run the build command again. It starts with a fresh environment each time. |

### Models

**You don't need to download these by hand.** The app gets them from the project's [Hugging Face page](https://huggingface.co/hacksider/deep-live-cam/tree/main), and you don't need an account.

<details>
<summary><strong>Model list and manual download</strong></summary>

| Model | What it does | When it downloads |
| --- | --- | --- |
| [inswapper_128.onnx](https://huggingface.co/hacksider/deep-live-cam/resolve/main/inswapper_128.onnx) (554 MB) | Swaps the face (required) | Mac: while building the app. Windows and Ubuntu: the first time you start the app. |
| Face detection, 5 files (about 340 MB) | Finds the faces (required) | Mac: while building the app. Windows and Ubuntu: the first time you process a photo or video, or use Live. |
| [gfpgan-1024.onnx](https://huggingface.co/hacksider/deep-live-cam/resolve/main/gfpgan-1024.onnx) (366 MB) | Sharpens the face (optional) | The first time you use this enhancer. |
| [GPEN-BFR-256.onnx](https://huggingface.co/hacksider/deep-live-cam/resolve/main/GPEN-BFR-256.onnx) (76 MB) | Sharpens the face (optional) | The first time you use this enhancer. |
| [GPEN-BFR-512.onnx](https://huggingface.co/hacksider/deep-live-cam/resolve/main/GPEN-BFR-512.onnx) (284 MB) | Sharpens the face (optional) | The first time you use this enhancer. |

**If a download stops,** run the same command again. It continues where it stopped.

**To add a model yourself,** click its link in the table and move the file to the right folder without renaming it:

- **Windows and Ubuntu:** the `models` folder inside the project folder.
- **Mac, before building:** the `models` folder inside the project folder. The build copies it for you.
- **Mac, after building:** in Finder, press **Command + Shift + G**, paste `~/Library/Application Support/Deep-Live-Cam/models` and press **Enter**. Put the file there.

If you already have `inswapper_128_fp16.onnx`, a smaller version meant mainly for NVIDIA cards, the app can use it instead of `inswapper_128.onnx`. You don't need both.

</details>

### Content filter

The app has an optional nudity filter. It is **off by default** and does not check Live webcam mode.

<details>
<summary><strong>How to turn it on</strong></summary>

- It only looks for nudity, and it can make mistakes.
- It needs PyTorch, which the standard setup and the Mac app do not include.

To use it on Windows, install PyTorch once, then start the app with the filter on. On Ubuntu, replace `venv\Scripts\python.exe` with `venv/bin/python`. If you already installed the NVIDIA packages, skip the first command.

```powershell
venv\Scripts\python.exe -m pip install torch
```

```powershell
venv\Scripts\python.exe run.py --nsfw-filter
```

If you have opened the app before, your saved settings replace this option and the filter stays off. Close the app, delete `switch_states.json` from the project folder, then run the command again. This also resets your other settings.

</details>

## Credits and license

Made by [hacksider](https://github.com/hacksider/Deep-Live-Cam) and [contributors](https://github.com/hacksider/Deep-Live-Cam/graphs/contributors), based on [roop](https://github.com/s0md3v/roop) by s0md3v. It uses [InsightFace](https://github.com/deepinsight/insightface) and [FFmpeg](https://ffmpeg.org/).

- **Code:** [GNU AGPL v3](LICENSE).
- **Models:** the InsightFace face swap and face detection models are [for non-commercial research purposes only](https://github.com/deepinsight/insightface?tab=readme-ov-file#license).

<h1 align="center">Deep-Live-Cam 2.2</h1>

<p align="center">
  Real-time face swap and video deepfake with a single click and only a single image.
</p>

<p align="center">
<a href="https://trendshift.io/repositories/11395" target="_blank"><img src="https://trendshift.io/api/badge/repositories/11395" alt="hacksider%2FDeep-Live-Cam | Trendshift" style="width: 250px; height: 55px;" width="250" height="55"/></a>
</p>

<p align="center">
  <img src="media/demo.gif" alt="Demo GIF" width="800">
</p>

<p align="center">
  <a href="#setup-guide"><strong>New here? Start with the step-by-step Setup Guide</strong></a>
</p>

> **About this copy:** this is a modified copy of [hacksider/Deep-Live-Cam](https://github.com/hacksider/Deep-Live-Cam) with a Mac app build and a new setup guide. The original developers don't maintain these changes, so please don't report problems with them to the original project.

##  Disclaimer

This deepfake software is designed to be a productive tool for the AI-generated media industry. It can assist artists in animating custom characters, creating engaging content, and even using models for clothing design.

We are aware of the potential for unethical applications and are committed to preventative measures. An optional filter can block images and videos that contain nudity. **It is off by default**, and it does not detect other sensitive material such as violence or war footage. See [Content filter](#content-filter). We will continue to develop this project responsibly, adhering to the law and ethics. We may shut down the project or add watermarks if legally required.

- Ethical Use: Users are expected to use this software responsibly and legally. If using a real person's face, obtain their consent and clearly label any output as a deepfake when sharing online.

- Content Restrictions: Do not use the software to create sexual, graphic or otherwise harmful content. The optional filter does not catch everything, so this is your responsibility.

- Legal Compliance: We adhere to all relevant laws and ethical guidelines. If legally required, we may shut down the project or add watermarks to the output.

- User Responsibility: We are not responsible for end-user actions. Users must ensure their use of the software aligns with ethical standards and legal requirements.

By using this software, you agree to these terms and commit to using it in a manner that respects the rights and dignity of others.

Users are expected to use this software responsibly and legally. If using a real person's face, obtain their consent and clearly label any output as a deepfake when sharing online. We are not responsible for end-user actions.

## Pre-built Deep-Live-Cam 2.9 Ultimate!

**This is a separate product from the original developers.** It is not the version in this repository, and you don't need it to follow the [Setup Guide](#setup-guide).

<p align="center">
  <a href="https://deeplivecam.net/index.php/quickstart">
    <img src="https://github.com/user-attachments/assets/fa2cdf79-c933-4b93-844a-b087192261ed" width="100%" alt="Lite / Ultimate Download Banner">
  </a>
</p>

<p align="center">
<a href="https://deeplivecam.net/index.php/plans/nvidia-gpu?plan_id=0&group_id=1">
  <img src="https://github.com/user-attachments/assets/56b61811-3a1e-4672-9b50-cf7f6e8e6852" width="40" alt="Windows">
</a>
  &nbsp;&nbsp;&nbsp;
<a href="https://deeplivecam.net/index.php/plans/nvidia-gpu?plan_id=0&group_id=2">
  <img src="https://github.com/user-attachments/assets/6538e3a6-c957-431a-b586-2d6abcf534dc" width="34" alt="Mac Silicon">
</a>
  &nbsp;&nbsp;&nbsp;
<a href="https://deeplivecam.net/index.php/plans/nvidia-gpu?plan_id=0&group_id=3">
  <img src="https://github.com/user-attachments/assets/ad45142e-426c-4364-a2a9-a512670cc62c" width="40" alt="CPU">
</a>
</p>

<p align="center">
  <strong>Windows • Mac Silicon • CPU • NVIDIA • AMD</strong>
</p>

<p align="center">
  Builds optimized for your hardware.
</p>

<p align="center">
  <a href="https://deeplivecam.net/index.php/quickstart">
    <img src="media/Download.png" width="280" alt="Download">
  </a>
</p>

> **Ultimate** includes **30+ exclusive features**, performance optimizations, and **priority support** We only have a single official website which is https://deeplivecam.net . Please be careful on where you download other versions of this application aside from that website and the [original GitHub repository](https://github.com/hacksider/Deep-Live-Cam).

Perfect if you want the fastest setup with **zero manual installation**, pre-configured dependencies, and optimized builds for every supported platform.

## TLDR; Live Deepfake in just 3 Clicks

Once the app is [set up](#setup-guide):

![easysteps](https://github.com/user-attachments/assets/af825228-852c-411b-b787-ffd9aac72fc6)
1. Select a face
2. Select which camera to use
3. Press live!

## Features & Uses - Everything is in real-time

### Forehead adjustment

In the compact Simple view, open **Preview** or **Live** and move **Face Masking → Forehead** to the right to keep more of the target's hairline and forehead. At 0% the swap is unchanged. At 100% it fades in at the eyebrows. The setting is saved and also applies to image and video exports.

### Mouth Mask

**Retain your original mouth for accurate movement using Mouth Mask**

<p align="center">
  <img src="media/ludwig.gif" alt="resizable-gif">
</p>

### Face Mapping

**Use different faces on multiple subjects simultaneously**

<p align="center">
  <img src="media/streamers.gif" alt="face_mapping_source">
</p>

### Your Movie, Your Face

**Watch movies with any face in real-time**

<p align="center">
  <img src="media/movie.gif" alt="movie">
</p>

### Live Show

**Run Live shows and performances**

<p align="center">
  <img src="media/live_show.gif" alt="show">
</p>

### Memes

**Create Your Most Viral Meme Yet**

<p align="center">
  <img src="media/meme.gif" alt="show" width="450"> 
  <br>
  <sub>Created using Many Faces feature in Deep-Live-Cam</sub>
</p>

### Omegle

**Example from a random video chat.** Omegle closed in 2023, so it can no longer be used. Tell people when you are using a face swap.

<p align="center">
  <video src="https://github.com/user-attachments/assets/2e9b9b82-fa04-4b70-9f56-b1f68e7672d0" width="450" controls></video>
</p>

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

Get consent before using a real person's face, and label the results as deepfakes when you share them.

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

**You don't need to download these by hand.** The app gets them from the project's [Hugging Face page](https://huggingface.co/hacksider/deep-live-cam/tree/main), and you don't need an account. This guide replaces the older instructions in `models/instructions.txt`.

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

**License:** the face swap and face detection models come from the InsightFace project, which allows them [for non-commercial research purposes only](https://github.com/deepinsight/insightface?tab=readme-ov-file#license).

### Content filter

The app has an optional filter that refuses images and videos containing nudity.

- It is **off by default**, and there is no button for it in the app.
- It only looks for nudity, and it can make mistakes.
- It checks photos and videos only. **It does not check Live webcam mode.**
- It needs PyTorch, which the standard setup and the Mac app do not include.

To use it on Windows, install PyTorch once, then start the app with the filter on. On Ubuntu, replace `venv\Scripts\python.exe` with `venv/bin/python`. If you already installed the NVIDIA packages, skip the first command.

```powershell
venv\Scripts\python.exe -m pip install torch
```

```powershell
venv\Scripts\python.exe run.py --nsfw-filter
```

If you have opened the app before, your saved settings replace this option and the filter stays off. Close the app, delete `switch_states.json` from the project folder, then run the command again. This also resets your other settings.

## Command Line Arguments (Unmaintained)

When the app window opens, your saved settings replace any matching options below.

```
options:
  -h, --help                                               show this help message and exit
  -s SOURCE_PATH, --source SOURCE_PATH                     select a source image
  -t TARGET_PATH, --target TARGET_PATH                     select a target image or video
  -o OUTPUT_PATH, --output OUTPUT_PATH                     select output file or directory
  --frame-processor FRAME_PROCESSOR [FRAME_PROCESSOR ...]  frame processors (choices: face_swapper, face_enhancer, ...)
  --keep-fps                                               keep original fps
  --keep-audio, --no-keep-audio                             keep or omit original audio
  --keep-frames                                            keep temporary frames
  --many-faces                                             process every face
  --nsfw-filter                                            filter NSFW images and videos (needs PyTorch)
  --map-faces                                              map source target faces
  --mouth-mask                                             mask the mouth region
  --video-encoder {libx264,libx265,libvpx-vp9}             adjust output video encoder
  --video-quality [0-51]                                   adjust output video quality
  --live-mirror                                            the live camera display as you see it in the front-facing camera frame
  --live-resizable                                         the live camera frame is resizable
  --max-memory MAX_MEMORY                                  maximum amount of RAM in GB
  --execution-provider {cpu} [{cpu} ...]                   available execution provider (choices: cpu, ...)
  --execution-threads EXECUTION_THREADS                    number of execution threads
  --det-size {160,320,640}                                 face detection input size
  -l LANG, --lang LANG                                     language of the app, such as en or es
  -v, --version                                            show program's version number and exit
```

Looking for a CLI mode? Using the -s/--source argument will make the run program in cli mode.

## Press

 - [**Ars Technica**](https://arstechnica.com/information-technology/2024/08/new-ai-tool-enables-real-time-face-swapping-on-webcams-raising-fraud-concerns/) - *"Deep-Live-Cam goes viral, allowing anyone to become a digital doppelganger"*
 - [**Yahoo!**](https://www.yahoo.com/tech/ok-viral-ai-live-stream-080041056.html) - *"OK, this viral AI live stream software is truly terrifying"*
 - [**CNN Brasil**](https://www.cnnbrasil.com.br/tecnologia/ia-consegue-clonar-rostos-na-webcam-entenda-funcionamento/) - *"AI can clone faces on webcam; understand how it works"*
 - [**Bloomberg Technoz**](https://www.bloombergtechnoz.com/detail-news/71032/kenalan-dengan-teknologi-deep-live-cam-bisa-jadi-alat-menipu) - *"Get to know Deep Live Cam technology, it can be used as a tool for deception."*
 - [**TrendMicro**](https://www.trendmicro.com/vinfo/gb/security/news/cyber-attacks/ai-vs-ai-deepfakes-and-ekyc) - *"AI vs AI: DeepFakes and eKYC"*
 - [**PetaPixel**](https://petapixel.com/2024/08/14/deep-live-cam-deepfake-ai-tool-lets-you-become-anyone-in-a-video-call-with-single-photo-mark-zuckerberg-jd-vance-elon-musk/) - *"Deepfake AI Tool Lets You Become Anyone in a Video Call With Single Photo"*
 - [**SomeOrdinaryGamers**](https://www.youtube.com/watch?time_continue=1074&v=py4Tc-Y8BcY) - *"That's Crazy, Oh God. That's Fucking Freaky Dude... That's So Wild Dude"*
 - [**IShowSpeed**](https://www.youtube.com/live/mFsCe7AIxq8?feature=shared&t=2686) - *"Alright look look look, now look chat, we can do any face we want to look like chat"*
 - [**TechLinked (Linus Tech Tips)**](https://www.youtube.com/watch?v=wnCghLjqv3s&t=551s) - *"They do a pretty good job matching poses, expression and even the lighting"*
 - [**IShowSpeed**](https://youtu.be/JbUPRmXRUtE?t=3964) - *"What the F***! Why do I look like Vinny Jr? I look exactly like Vinny Jr!? No, this shit is crazy! Bro This is F*** Crazy!"*


## Credits

-   [ffmpeg](https://ffmpeg.org/): for making video-related operations easy
-   [Henry](https://github.com/henryruhs): One of the major contributor in this repo
-   [deepinsight](https://github.com/deepinsight): for their [insightface](https://github.com/deepinsight/insightface) project which provided a well-made library and models. Please be reminded that the [use of the model is for non-commercial research purposes only](https://github.com/deepinsight/insightface?tab=readme-ov-file#license).
-   [havok2-htwo](https://github.com/havok2-htwo): for sharing the code for webcam
-   [GosuDRM](https://github.com/GosuDRM): for the open version of roop
-   [pereiraroland26](https://github.com/pereiraroland26): Multiple faces support
-   [vic4key](https://github.com/vic4key): For supporting/contributing to this project
-   [kier007](https://github.com/kier007): for improving the user experience
-   [qitianai](https://github.com/qitianai): for multi-lingual support
-   [laurigates](https://github.com/laurigates): Decoupling stuffs to make everything faster!
-   [maxwbuckley](https://github.com/maxwbuckley): For making the effort to optimize this for mac!
-   and [all developers](https://github.com/hacksider/Deep-Live-Cam/graphs/contributors) behind libraries used in this project.
-   Footnote: Please be informed that the base author of the code is [s0md3v](https://github.com/s0md3v/roop)
-   All the wonderful users who helped make this project go viral by starring the repo ❤️

[![Stargazers](https://reporoster.com/stars/hacksider/Deep-Live-Cam)](https://github.com/hacksider/Deep-Live-Cam/stargazers)

## Contributions

![Alt](https://repobeats.axiom.co/api/embed/fec8e29c45dfdb9c5916f3a7830e1249308d20e1.svg "Repobeats analytics image")

## Stars to the Moon 🚀

<a href="https://star-history.com/#hacksider/deep-live-cam&Date">
 <picture>
   <source media="(prefers-color-scheme: dark)" srcset="https://api.star-history.com/svg?repos=hacksider/deep-live-cam&type=Date&theme=dark" />
   <source media="(prefers-color-scheme: light)" srcset="https://api.star-history.com/svg?repos=hacksider/deep-live-cam&type=Date" />
   <img alt="Star History Chart" src="https://api.star-history.com/svg?repos=hacksider/deep-live-cam&type=Date" />
 </picture>
</a>

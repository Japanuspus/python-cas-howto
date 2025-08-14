# python CAS howto

This project shows how to use the python ecosystem as a computer algebra system (CAS) in the least painful way as of 2025.
Target audience is anyone who need a CAS as a tool and who may be interested in learning python but are not yet experts in either the available components in the python ecosystem, or in the intricacies of python package management.

## What you will get

After installing uv and downloading this project as described in the [installation](#installation)-section below, double-clicking the `run-jupyter` script will open a [jupyter lab](https://jupyterlab.readthedocs.io/en/latest/) session with [sympy](https://www.sympy.org/en/index.html) available.

![screenshot of active jupyter sympy session with context help](./assets/jupyter-sympy-demo.png)

The system will not be as smooth as dedicated CAS systems, such as the commercial products from Maple or Mathematica, or the FOSS-soluton Sage Math, but on the other hand it will give you an opportunity to learn about python while working with your CAS, and you will also get the benefit of the streamlined installation process for standard python tools.

## Installation

To install and work with this project, you must install uv and download the files of this repository.

### Install uv

Follow the steps for the "standalone installer" on the [installation](https://docs.astral.sh/uv/getting-started/installation/#standalone-installer)-page of the `uv`-docs.

### Download this repository to your local machine

First step is to decide where to put the files: when working with the project, a lot of temporary files will be created, so you should not use a synced folder (i.e. anywhere in your local dropbox, OneDrive or Google drive folders). 
Personally, I typically create a folder called `~/code` on Linux or Macos or `C:\Code` on Windows for this type of thing, and then create the project folder as a subfolder of those.

Once you have decided on a location, there are many ways to download the files from github, as documented on [this](https://docs.github.com/en/get-started/start-your-journey/downloading-files-from-github) page.

If you are not interested in learning the details of git, the simplest is to download them as a zip-file from [here](https://github.com/Japanuspus/python-cas-howto/archive/refs/heads/master.zip), and then moving the unzipped files to the right place.

## How to run the system

Simplest way is to double-click the relevant `run-jupyter`-script for your platform.

- `.sh` for Linux
- `.command` for MacOS
- `.cmd` for MS Windows

These are not tested - please report issues.

A nicer way if you are ok with using a terminal is to run the following in the project folder:

    uv run jupyter lab

### ... and how to stop it

One of the complications of jupyter notebooks is that they are a bit complicated to shut down because there are three components: 
- the jupyter lab server
- the browser window interacting with the server
- the jupyter kernel handling your notebook 

The simplest ways to shut down the server (and the kernel) is
- press ctrl-C twice in the terminal, or
- press "quit" in the file menu in the browser page.

After this you can close the browser window.

## What parts are this project made of - and why

- python
- sympy (sage math)
- jupyter (vscode)
- uv (conda, poetry, pip/setuptools)



## Where to go from here

### VS Code integration

### Jupyter outside projects




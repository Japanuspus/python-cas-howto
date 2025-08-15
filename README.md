# Python CAS howto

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

Although I call this project a "Python CAS", there are many layers and python is only one of them.
I will outline all the components here, but a detailed discussion of the inner parts will happen in the intro notebook instead of here.

### SymPy: A python package for symbolic math

[SymPy](https://docs.sympy.org/latest/index.html) is the part that knows about symbols, calculus, algebra, etc.
The main alternative would be [SageMath](https://www.sagemath.org/), which is aimed squarely at being a CAS. Sage and SymPy share many components, and with some hacking you can access all the sagemath functionality from standard python.
I use sympy over sage here because my experience have been that maintaining the separate sage installation always causes issues for me. Your experience may differ.

### Jupyter 

[Jupyter Lab](https://jupyterlab.readthedocs.io/en/latest/) is a notebook interface to python. To see what that means study the intro notebook
Some people hate notebooks.
Besides jupyter, you can also work with notebooks from [VS Code](https://code.visualstudio.com/docs/datascience/jupyter-notebooks), a much used programming editor.

### uv

`uv` from [astral](https://docs.astral.sh/uv/) is a package manager for python.

Package managers solve the problem of keeping track of which combination of core python and packages you want to use for a given project.
Over the years, there have been many different ways of doing this in the python community, and currently you will see many people using
- pip/setuptools
- poetry
- conda
- virtualenv

Historically, python was intended to work with a single system-wide installation, but this setup did not allow separate installs with incompatible sets of packages.
As a solution to this, various approaches were tried to manage "virtual environments" or "venvs". 
A "venv" is simply a folder hierarchy with all the components of a python system and supporting tools. Once you have run jupyter in this project, you will see the venv stored in a (hidden) `.venv` folder that you can explore.

The reason I have chosen to use `uv` here is that in addition to handling the building of venvs extremely well, it has also added a set of features for working with python for standalone tools.
This has completely changed the possibilities for using python tools with complex dependencies, such as jupyter in our case.




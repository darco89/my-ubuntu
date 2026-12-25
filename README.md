# my-ubuntu

**Short description:** An ubuntu "companion".

**Premises:**
- Meant to leave original Ubuntu in WSL2 as pristine as possible. 
- Bridges Ubuntu with my Windows working folders, that have scripts and applications to execute there.
- Makes it easier to perform the operations I really need in Ubuntu (I'm using [Cmder](https://cmder.app/) terminal tabs).

> **This is part of a collection of projects in which I'm sharing how I setup my local AI Agents.** I hate using terminals and memorize commands. The apps and components in the project, make it easier to handle what I really need to do in Ubuntu environment to control my agents.

This project contains everything I use to be executed on Ubuntu, but is stored, developed and maintained on Windows. You can find components like:
- Shell Scripts with environment settings
- Shell Scripts providing screens ("apps") 
- Apps:
  - mule - main app, with screen containing shortcuts to all apps and favorite commands (ubuntu)
  - mylal - organizing launchers for agents running on llama.cpp (ubuntu)
  - mumon - to monitor my llama processes and ubuntu system (ubuntu)
  - devpg - a playground area for quick scripts (on windows) execution (on ubuntu)

## Readme Contents
- About this repository
- My unix applications
- My system environment configurations

# my-ubuntu repository 

## Workflow
- main — stable, tested releases only.
- development — release candidates and integrated features.
- feature/* — ongoing development, experiments and evaluations.

## Branching Rules
- Create feature branches from development.
- Merge completed features into development through Pull Requests.
- Merge tested release candidates from development into main through Pull Requests.
- Keeping main stable and "releasable", for others to use. Still subject to variables/constants like paths resetting.

# My unix apps

I did a few *shell scripts* that provide a basic terminal interface and called it "apps".
Know more about them below.

## MULE - My Ubuntu Launcher Express

It is a standalone unix based application made to facilitate agents launching and monitoring.

<img src="showroom/mule.png" alt="MULE main screen" width="700" />

From the main screen you have some ''speed dial'' unix commands and options to:
- Switch to `mumon` - "my ubuntu monitor" application.
- Switch to `mylal` - "my llama agents launcher" application.
- Switch to `dev-pg` - "development playground" application.

> ### App `mumon`

Monitor Ubuntu

<img src="showroom/mumon.png" alt="mumon - my ubuntu monitor" width="700" />

> ### App `mylal`

Launch your Agents

<img src="showroom/mylal.png" alt="mylal - my llama agents launcher" width="700" />

> ### App `devpg`

Some ad-hoc scripts and other things cooking

<img src="showroom/devpg-execute.png" alt="devpg - my development playground" width="700" />

# My environment configurations 

I avoid editting Ubuntu's files directly and instead I use the following:

## system-scripts directory

Other Ubuntu scripts and configurations used by this project's apps.

Used to store Environment custom configs (*e.g., **.bashrc** and **.bash_aliases***).

Used to store scripts shared among ***my applications*** (*e.g., **utils.sh***).

> ### utils.sh

**Contents:**

  Global constants.

> ### boot-env.sh

**Contents:**

  This file content would otherwise be in your `~\.bashrc` file. 
I edited my .bashrc file to invoke this script, instead of including my modifications in it.

#### **Load this project's environment variables:**
    if [ -f /mnt/k/Arco/Dev/my-ubuntu/system-scripts/boot-env.sh ]; then
        source /mnt/k/Arco/Dev/my-ubuntu/system-scripts/boot-env.sh
    fi


> ### boot-aliases.sh

**Contents:**

  This file content would otherwise be in your `~\.bash_aliases` file. 
I edited my .bash_aliases file to invoke this script, instead of including my modifications in it.

#### **Load this project's custom aliases:**

    if [ -f /mnt/k/Arco/Dev/my-ubuntu/system-scripts/boot-aliases.sh ]; then
        source /mnt/k/Arco/Dev/my-ubuntu/system-scripts/boot-aliases.sh
    fi
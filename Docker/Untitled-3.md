CONTAINER vs VIRTUAL MACHINE:
==============================

VIRTUAL MACHINE:
----------------
[Your App]
[Guest OS - Ubuntu]
[Hypervisor]
[Host OS]
[Hardware]

Size: 5-20GB
Boot time: 1-2 minutes
Resources: Heavy

CONTAINER:
----------
[Your App]
[Container Engine - Docker]
[Host OS]
[Hardware]

Size: 50-500MB
Boot time: 1-5 seconds
Resources: Lightweight

CONTAINERS SHARE HOST OS KERNEL!
No need for full OS copy!


KEY BENEFITS:
=============

1. CONSISTENCY
   - Same environment everywhere
   - "Works on my machine" = "Works everywhere!"

2. LIGHTWEIGHT
   - MBs instead of GBs
   - Run 10 containers vs 2 VMs on same server

3. FAST
   - Start in seconds (VMs take minutes)
   - Stop instantly

4. PORTABLE
   - Build once, run anywhere
   - Laptop → Test server → Production

5. ISOLATED
   - Each container independent
   - One crashes → Others unaffected

6. RESOURCE EFFICIENT
   - Share OS kernel
   - Minimal overhead
   - More apps per server = Save money!


REAL NUMBERS:
-------------

Without Containers (VMs):
- 1 server (16GB RAM, 500GB disk)
- Can run: 3-4 VMs
- Each VM: ~4GB RAM, ~100GB disk

With Containers:
- Same server
- Can run: 20-50 containers!
- Each container: ~500MB RAM, ~200MB disk

10X MORE EFFICIENT!
```


"Containers = Lightweight, portable packaging for applications.

**Key concept:** Containers share the host OS kernel. They don't need a full OS copy like VMs.

**This makes them:**
- 10-100x smaller
- 10-100x faster to start
- Much more resource-efficient

**As DevOps engineer, you'll deploy EVERYTHING in containers!**

Now let me introduce DOCKER..."

---


### **Step 4: Docker Explained**

**[Type in Notepad]:**
```
DOCKER - CONTAINER PLATFORM
============================

What is Docker?
---------------
The most popular container platform
Think: Microsoft Word of containers!

Docker provides:
✅ Tools to build containers
✅ Tools to run containers
✅ Tools to share containers
✅ Easy-to-use commands


DOCKER ARCHITECTURE:
====================
Components:
-----------

1. DOCKER ENGINE
   - Core software that runs containers
   - Installed on your computer/server

2. DOCKER IMAGE
   - Blueprint/Template for container
   - Read-only
   - Contains everything app needs
   - Like: Recipe for a dish

3. DOCKER CONTAINER
   - Running instance of image
   - Writable
   - Isolated environment
   - Like: Actual cooked dish from recipe

4. DOCKERFILE
   - Text file with instructions
   - Defines how to build image
   - Like: Recipe written down

5. DOCKER REGISTRY
   - Storage for images
   - Docker Hub = public registry
   - Like: Recipe book library


ANALOGY - COOKIE MAKING:
========================

Dockerfile = Recipe (instructions)
    ↓
Docker Image = Cookie dough (prepared, ready to bake)
    ↓
Docker Container = Baked cookies (running, consumable)

Docker Registry = Recipe website (share with others)


THE DOCKER WORKFLOW:
====================

STEP 1: WRITE DOCKERFILE
------------------------
FROM ubuntu:22.04
RUN apt-get update
RUN apt-get install -y python3
COPY app.py /app/
CMD ["python3", "/app/app.py"]

STEP 2: BUILD IMAGE
-------------------
docker build -t my-app .

STEP 3: RUN CONTAINER
---------------------
docker run my-app

STEP 4: SHARE (Optional)
------------------------
docker push my-app


KEY DOCKER CONCEPTS:
====================

IMAGE vs CONTAINER:
-------------------
IMAGE = Template (static, reusable)
CONTAINER = Instance (running, temporary)

Think:
- Image = Class in programming
- Container = Object/Instance

One image → Many containers!

Example:
nginx:latest (image)
  ↓
  → Container 1 (running)
  → Container 2 (running)
  → Container 3 (running)


LAYERS:
-------
Images built in layers (like cake!)

Layer 1: Base OS (Ubuntu) linux, macos, debian, windows
Layer 2: Install Python, npm, php, 
Layer 3: Copy code
Layer 4: Install dependencies

Efficient: Layers cached & shared!


DOCKER HUB:
-----------
Public registry of Docker images

Like: GitHub for containers!

Official images available:
- ubuntu
- nginx - webserver
- python
- nodejs
- mysql
- redis
- pgsql (postgres)

You can: Pull → Use → Modify → Push your own!
"Docker = Platform for building and running containers.
Three key things:

Dockerfile = Instructions (recipe)
Image = Built package (cookie dough)
Container = Running instance (baked cookies)

Image vs Container:

Image = static template
Container = running instance
One image can create many containers!

Docker Hub = GitHub for containers

Thousands of pre-built images
Pull and use immediately
Share your own images

Let me show you Docker in action..."

0:35 - 0:50 (15 MIN): DOCKER BASICS DEMO
Step 5: First Docker Commands
Switch to Terminal
"Let's run our first container!
I'll use nginx (web server) as example."

1. Check Docker Installation
TYPE:
bash
docker --version
```

**Output:**
```
Docker version 24.0.7
"Docker installed! Let's check if Docker daemon is running:"
TYPE:
docker ps
```

**Output:**
```
CONTAINER ID   IMAGE     COMMAND   CREATED   STATUS    PORTS     NAMES
What to Say:
"Empty list = No containers running yet. Let's change that!"

2. Run First Container
TYPE:
bashdocker run -d -p 8080:80 --name my-web nginx
```
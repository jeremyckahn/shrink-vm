# shrink-vm

A Docker-based wrapper for the `virt-sparsify` command in the `libguestfs-tools` Linux package.

## Prerequisites

- Docker
- Make

## Building the container

To build the Docker container, run the following command:

```bash
make build
```

## Usage

To use the `virt-sparsify` command on a VM disk, you need to mount the disk's directory into the container. The following example demonstrates how to sparsify a qcow2 image:

```bash
docker run --rm -v /path/to/your/disk:/data shrink-vm /data/your-disk.qcow2 /data/your-sparsified-disk.qcow2
```

Replace `/path/to/your/disk` with the absolute path to the directory containing your VM disk and `your-disk.qcow2` with the name of your disk.

## In-place sparsifying

You can also use `virt-sparsify` with the `--in-place` option to modify the disk image directly.

> [!WARNING]
> **This is a destructive operation.**
> - The virtual machine **must** be shut down before running this command.
> - It is strongly recommended to back up the disk image before proceeding.
> - Do not use this command on a disk image that has snapshots.

```bash
docker run --rm -v /path/to/your/disk:/data shrink-vm --in-place /data/your-disk.qcow2
```

## Cleaning up

To remove the Docker image, run:

```bash
make clean
```

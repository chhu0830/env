# env


## Feature
* Easy install
  * Full or partial install
* Auto update
  * Set env variable
* Light
* Cross Platform
* Virtual environ


## 00-system

### Mount Windows Directory
- `$ sudo pacman --noconfirm --needed -S cifs-utils`
- Persistent Mount

  ```
  /etc/fstab
  ----------
  //<windows ip>/<path>   <mount path>    cifs    rw,_netdev,exec,credentials=</path/to/credentials>,uid=<user>,gid=<user>,dir_mode=0755    0 0' >> /etc/fstab
  ```

  ```
  </path/to/credentials>
  ----------------------
  username=<username>
  password=<password>
  ```

- Windows Settings
  https://www.howtogeek.com/176471/how-to-share-files-between-windows-and-linux/

### Mount VMware Shared Folder
- Manually Mount

  ```
  sudo vmhgfs-fuse .host:/ /mnt/hgfs/ -o allow_other -o uid=1000
  ```

- Persistent Mount

  ```
  /etc/fstab
  ----------
  vmhgfs-fuse    /mnt/hgfs    fuse    defaults,allow_other    0    0
  ```

### Mount WSL
- Persistent Mount

  ```
  C:\                     /mnt/c  drvfs   rw,noatime,dirsync,aname=drvfs,path=C:\,uid=1000,gid=1000,metadata,umask=022,fmask=011,symlinkroot=/mnt/,mmap,access=client,msize=65536,trans=fd,rfd=8,wfd=8    0 0
  ```

### Rename Default Folder
- `~/.config/user-dirs.dirs`

### Docker
`docker run -it --rm -e DISPLAY=$DISPLAY -v $HOME/.Xauthority:/root/.Xauthority --network=host ubuntu`

### ArchLinux
* frontal
* rclone
* vmware-tool


## 01-basic
* powerpill
* yay


## 02-shell
* zsh
* zplug


## 03-util

### vim
http://vimregex.com/
* auto-complete
  * IntelliSense
  * https://buzzorange.com/techorange/2019/08/02/nice-coding-tool
* coding style plugin
* find library definition
* folding by syntax

### git

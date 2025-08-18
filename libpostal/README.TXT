1. create the deb package for libpostal

    make -C debian build clean

    output in:
        debian/build/libpostal.bookworm.amd64.20250716.019f9ae.tgz
        debian/build/libpostal.bookworm.amd64.20250716.019f9ae_1-2_all.deb

3. create the wheel for pypostal
    make -C debian python

    output in:
        debian/build/bookworm/postal-1.1.10-cp311-cp311-linux_x86_64.whl


2. create the demo

    make -C debian demo

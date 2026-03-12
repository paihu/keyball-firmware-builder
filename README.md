usage

build image
```
docker build -t keyball-builder .
```

run example
```
docker run --rm -it -v `pwd`:/tmp keyball-builder
make keyball/keyball44:via
mv keyball_keyball44_via.hex /tmp
chown 1000:1000 /tmp/keyball_keyball44_via.hex
exit
```


set -e

mkdir -p obj
javac -d obj $(find src -name '*.java')

mkdir -p out
jar --create --file "out/http_t-$(cat VERSION | tr "." "-").jar" -C obj .

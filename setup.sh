#!/data/data/com.termux/files/usr/bin/bash
set -e

echo "[1/4] Updating Termux and enabling root-repo..."
pkg update -y && pkg upgrade -y
pkg install root-repo python-pip -y
pkg update -y

echo "[2/4] Installing pre-built Frida and Python dependencies..."
pkg install frida frida-python -y
pip install colorama prompt-toolkit pygments websockets

echo "[3/4] Copying frida-server to /data/local/tmp/ and creating sillybypass.js..."
cat /data/data/com.termux/files/usr/bin/frida-server | su -c "cat > /data/local/tmp/frida-server && chmod 755 /data/local/tmp/frida-server"

cat << 'EOF' > ~/sillybypass.js
Java.perform(function () {
    var File = Java.use("java.io.File");
    File.exists.implementation = function () {
        var path = this.getPath();
        if (path !== null && (path.indexOf("/su") !== -1 || path.indexOf("magisk") !== -1)) {
            return false;
        }
        return this.exists.call(this);
    };

    var PM = Java.use("android.app.ApplicationPackageManager");
    var NameNotFoundException = Java.use("android.content.pm.PackageManager$NameNotFoundException");
    PM.getPackageInfo.overload("java.lang.String", "int").implementation = function (pkg, flags) {
        if (pkg !== null && (pkg.indexOf("magisk") !== -1 || pkg.indexOf("superuser") !== -1)) {
            throw NameNotFoundException.$new(pkg);
        }
        return this.getPackageInfo.call(this, pkg, flags);
    };
});
EOF

echo "[4/4] Creating 'sb' and 'setupsb' shortcuts..."
mkdir -p ~/.shortcuts
cat << 'EOF' > ~/.shortcuts/quest-bypass.sh
#!/data/data/com.termux/files/usr/bin/bash

if ! pgrep -f "/data/local/tmp/frida-server" > /dev/null; then
    echo "Starting frida-server..."
    su -c "/data/local/tmp/frida-server &"
    sleep 2
fi

echo "Attaching sillybypass.js..."
python -m frida_tools.repl -H 127.0.0.1 -n com.oculus.appsafety -l ~/sillybypass.js
EOF
chmod +x ~/.shortcuts/quest-bypass.sh

cp "$0" ~/setupsb.sh 2>/dev/null || true
chmod +x ~/setupsb.sh

if ! grep -q 'alias sb=' ~/.bashrc 2>/dev/null; then
    echo 'alias sb="~/.shortcuts/quest-bypass.sh"' >> ~/.bashrc
fi

if ! grep -q 'alias setupsb=' ~/.bashrc 2>/dev/null; then
    echo 'alias setupsb="~/setupsb.sh"' >> ~/.bashrc
fi

echo ""
echo "Done! Run 'source ~/.bashrc && sb' (or just 'sb' next time) to launch sillybypass.js."

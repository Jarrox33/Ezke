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

# eXist-db homepage XAR

This is the homepage app started in March 2014

## Building

call `ant` in the root directory to create the xar application file. This needs `npm` on the path.

The frontend libraries (Bootstrap, jQuery, Font Awesome, ...) are npm dependencies listed in `package.json`.
The build installs them with `npm ci --omit=dev` and copies the files the pages load into `components/`,
which is not under version control. To get `components/` without building the xar, run `ant components`.

Note: optimization does not work at the moment so files stay uncompressed.

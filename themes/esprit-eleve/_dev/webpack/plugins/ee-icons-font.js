/**
 * Plugin générant une police avec des icônes d'un dossier.
 * Notes sur les svg:
 *  - Ne pas avoir d'en-tête xml (ex: <?xml version="1.0" encoding="iso-8859-1"?>)
 *  - Ne pas avoir de commentaire (selon de quel soft vient le svg
 *    il peut y avoir des "Généré avec ...")
 *  - Ne pas avoir de clipPath dans le svg
 *  - Si possible n'avoir qu'un <path></path>
 *  - Idéalement en noir
 * Il se peut qu'une icône passe la génération mais ne s'affiche pas bien
 * en front à cause des points ci-dessus
 */
/* eslint-disable */
module.exports = class SVGIconsFontGenerator {
    constructor({
        mode = 'development',
        rootDir = '.',
        fontName = 'icons',
        fontPath = './webfonts/',
        baseDir = './icons/',
        excludesFiles = ['.DS_Store', '.gitkeep'],
        hashPath = './webfonts/hash.json',
        cssPath = './_dev/css/abstracts/',
        classNamePrefix = 'icon',
    } = {}) {
        this.fs = require('fs');
        this.path = require('path');
        this.mode = mode;

        this.rootDir = rootDir;
        this.fontName = fontName;
        this.fontPath = fontPath;
        this.fontPathResolved = this.path.resolve(this.rootDir, fontPath);
        this.baseDir = this.path.resolve(this.rootDir, baseDir);
        this.excludesFiles = excludesFiles;
        this.hashPath = this.path.resolve(this.rootDir, hashPath);
        this.cssPath = cssPath;
        this.classNamePrefix = classNamePrefix;
        this.firstRun = true;
    }

    apply(compiler) {
        compiler.hooks.beforeCompile.tap('SVGIconsFontGenerator', (compiler) => {
            this.svgfont();
            if (this.mode === 'development') {
                this.fs.watch(
                    this.baseDir,
                    null,
                    (eventType, filename) => {
                        this.svgfont();
                    },
                );
            }
        });
    }

    svgfont() {
        const files = this.fs.readdirSync(this.baseDir);
        const icons = [];
        // get only svg to prevent running the script with unexpected files
        files.forEach((file) => {
            if (this.path.extname(file) == ".svg")
                icons.push(file);
        });
        if(icons.length > 0) {
            const svgtofont = require('svgtofont');
            const that = this;
            // sort icons by date
            icons.sort(function(a, b) {
                return that.fs.statSync(`${that.baseDir}/${a}`).mtime.getTime() - 
                       that.fs.statSync(`${that.baseDir}/${b}`).mtime.getTime();
            });
            if (this.firstRun || this.iconsHaveChange(icons)) {
                this.firstRun = false;
                svgtofont({
                    src: this.baseDir, // svg path
                    dist: this.fontPathResolved, // output path
                    fontName: this.fontName, // font name
                    css: {
                        output: `../${this.cssPath}/`, // file location
                        cssPath: `../${this.fontPath}`, // font path in font-face
                        include: /scss/, // add only scss files
                        fileName: `_${this.fontName}`,
                        fontSize: '20px',
                        fontWeight: '700',
                    }, // Create CSS files.
                    classNamePrefix: this.classNamePrefix,
                    svgicons2svgfont: {
                        fontHeight: 1000,
                        normalize: true
                    },
                }).then(() => {
                    console.log('SVGIconsFontGenerator done!');
                });
            }
        }
    }

    // check if the icons have changed
    iconsHaveChange(icons) {
        if (typeof icons !== 'undefined' && icons.length > 0) {
            // create hash with all the icons names
            const hash = this.stringToHash(icons.join(''));
            if (!this.fs.existsSync(this.hashPath)) {
                this.fs.writeFileSync(this.hashPath, JSON.stringify({ wif: hash }));
                return true;
            } else {
                const hashes = require(this.hashPath);
                // if the proprety is not defined or different from the current hash
                if(typeof hashes.wif === 'undefined' || hashes.wif != hash) {
                    hashes.wif = hash;
                    console.log(hashes)
                    const jsonHash = JSON.stringify(hashes);
                    // set the new hash
                    this.fs.writeFile(this.hashPath, jsonHash, err => {
                        if (err) {
                            console.log('Error writing hash file', err)
                        } else {
                            console.log('Successfully wrote hash file')
                        }
                    });
                    return true;
                }
            }
        }
        return false;
    }

    stringToHash(string) {
        let hash = 0;

        if (string.length === 0) return hash;

        for (let i = 0; i < string.length; i++) {
            const char = string.charCodeAt(i);
            hash = ((hash << 5) - hash) + char;
            hash = hash & hash;
        }

        return hash;
    }
};
/* eslint-enable */

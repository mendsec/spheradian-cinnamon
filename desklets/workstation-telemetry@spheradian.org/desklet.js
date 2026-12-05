const Desklet = imports.ui.desklet;
const GLib = imports.gi.GLib;
const St = imports.gi.St;

class WorkstationTelemetryDesklet extends Desklet.Desklet {
    constructor(metadata, deskletId) {
        super(metadata, deskletId);
        this._timeoutId = 0;

        this._card = new St.BoxLayout({
            vertical: true,
            style_class: "workstation-card"
        });

        this._header = new St.Label({
            text: `WORKSTATION OS // ${GLib.get_host_name().toUpperCase()}`,
            style_class: "workstation-header"
        });

        this._loadLabel = new St.Label({ text: "LOAD   : --", style_class: "workstation-row" });
        this._memLabel = new St.Label({ text: "MEMORY : --", style_class: "workstation-row" });
        this._wsLabel = new St.Label({ text: "GALAXY : --", style_class: "workstation-row" });

        this._legend = new St.Label({
            text: "★ CORE  ■ WORK  ● APP  ◆ NET  ▲ DISP",
            style_class: "workstation-muted"
        });

        this._card.add_child(this._header);
        this._card.add_child(this._loadLabel);
        this._card.add_child(this._memLabel);
        this._card.add_child(this._wsLabel);
        this._card.add_child(this._legend);

        this.setContent(this._card);
        this._update();
        this._timeoutId = GLib.timeout_add_seconds(GLib.PRIORITY_LOW, 5, () => {
            this._update();
            return GLib.SOURCE_CONTINUE;
        });
    }

    _readProc(path) {
        try {
            const [ok, bytes] = GLib.file_get_contents(path);
            if (!ok) return "";
            return new TextDecoder("utf-8").decode(bytes);
        } catch (e) {
            return "";
        }
    }

    _update() {
        const loadRaw = this._readProc("/proc/loadavg").trim().split(/\s+/);
        const loadText = loadRaw.length >= 3 ? `${loadRaw[0]} ${loadRaw[1]} ${loadRaw[2]}` : "n/a";
        this._loadLabel.set_text(`LOAD   : ${loadText}`);

        const memInfo = this._readProc("/proc/meminfo");
        const totalMatch = memInfo.match(/MemTotal:\s+(\d+)\s+kB/);
        const availMatch = memInfo.match(/MemAvailable:\s+(\d+)\s+kB/);
        if (totalMatch && availMatch) {
            const totalGiB = parseInt(totalMatch[1], 10) / (1024 * 1024);
            const availGiB = parseInt(availMatch[1], 10) / (1024 * 1024);
            const usedGiB = totalGiB - availGiB;
            this._memLabel.set_text(`MEMORY : ${usedGiB.toFixed(1)} / ${totalGiB.toFixed(1)} GiB`);
        }

        const wsIndex = global.workspace_manager
            ? global.workspace_manager.get_active_workspace_index() + 1
            : 1;
        this._wsLabel.set_text(`GALAXY : G${wsIndex} (PLANISPHERE)`);
    }

    on_desklet_removed() {
        if (this._timeoutId) {
            GLib.source_remove(this._timeoutId);
            this._timeoutId = 0;
        }
    }
}

function main(metadata, deskletId) {
    return new WorkstationTelemetryDesklet(metadata, deskletId);
}

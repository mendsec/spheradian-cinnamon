const Applet = imports.ui.applet;
const Main = imports.ui.main;
const PopupMenu = imports.ui.popupMenu;
const St = imports.gi.St;

const DOMAINS = [
    { id: "domain-trusted", motif: "■", label: "TRUSTED // WORK" },
    { id: "domain-isolated", motif: "●", label: "ISOLATED // APP" },
    { id: "domain-untrusted", motif: "◆", label: "UNTRUSTED // NET" },
    { id: "domain-disposable", motif: "▲", label: "DISP // RED" },
    { id: "domain-core", motif: "★", label: "CORE // VAULT" }
];

class SpheradianHudApplet extends Applet.TextApplet {
    constructor(metadata, orientation, panelHeight, instanceId) {
        super(orientation, panelHeight, instanceId);
        this._domainIndex = 0;
        this._signals = [];

        this.actor.add_style_class_name("spheradian-hud-pill");
        this._buildContextMenu();
        this._connectSignals();
        this._refresh();
    }

    _buildContextMenu() {
        const expoItem = new PopupMenu.PopupMenuItem("Planisphere Overview (Expo)");
        expoItem.connect("activate", () => Main.expo.toggle());
        this._applet_context_menu.addMenuItem(expoItem);

        const scaleItem = new PopupMenu.PopupMenuItem("Window Spread (Scale)");
        scaleItem.connect("activate", () => Main.overview.toggle());
        this._applet_context_menu.addMenuItem(scaleItem);

        const domainItem = new PopupMenu.PopupMenuItem("Cycle Trust Domain");
        domainItem.connect("activate", () => this.on_applet_clicked());
        this._applet_context_menu.addMenuItem(domainItem);
    }

    _connectSignals() {
        const wsManager = global.workspace_manager;
        if (wsManager) {
            this._signals.push({
                obj: wsManager,
                id: wsManager.connect("active-workspace-changed", () => this._refresh())
            });
        }
        if (global.display) {
            this._signals.push({
                obj: global.display,
                id: global.display.connect("window-created", () => this._refresh())
            });
        }
        if (global.screen) {
            this._signals.push({
                obj: global.screen,
                id: global.screen.connect("window-removed", () => this._refresh())
            });
        }
    }

    _refresh() {
        const wsIndex = global.workspace_manager
            ? global.workspace_manager.get_active_workspace_index() + 1
            : 1;
        const ws = global.workspace_manager
            ? global.workspace_manager.get_active_workspace()
            : null;
        const winCount = ws ? ws.list_windows().filter(w => !w.is_skip_taskbar()).length : 0;

        const domain = DOMAINS[this._domainIndex];
        for (const d of DOMAINS) {
            this.actor.remove_style_class_name(d.id);
        }
        this.actor.add_style_class_name(domain.id);

        this.set_applet_label(
            `[G${wsIndex} // PLANISPHERE]  ${domain.motif} ${domain.label}  ·  ${winCount} WIN`
        );
        this.set_applet_tooltip(
            `Active Galaxy: G${wsIndex}\nTrust Domain: ${domain.label}\nClick to cycle domain · Right-click for Overview`
        );
    }

    on_applet_clicked() {
        this._domainIndex = (this._domainIndex + 1) % DOMAINS.length;
        this._refresh();
    }

    on_applet_removed_from_panel() {
        for (const sig of this._signals) {
            if (sig.obj && sig.id) {
                sig.obj.disconnect(sig.id);
            }
        }
        this._signals = [];
    }
}

function main(metadata, orientation, panelHeight, instanceId) {
    return new SpheradianHudApplet(metadata, orientation, panelHeight, instanceId);
}

// Steps window.zoomLevel by a configurable amount. The built-in zoom commands
// step by 1 and round to a whole level, so fractional steps need the setting.
const vscode = require('vscode');

const MIN_LEVEL = -8; // VS Code's own zoom limits
const MAX_LEVEL = 8;

async function step(direction) {
  const step = vscode.workspace.getConfiguration('windowZoomStep').get('step', 0.25);
  const win = vscode.workspace.getConfiguration('window');
  const current = win.get('zoomLevel', 0);
  const next = Math.min(MAX_LEVEL, Math.max(MIN_LEVEL, Math.round((current + direction * step) * 100) / 100));
  if (next === current) return;

  await win.update('zoomLevel', next, vscode.ConfigurationTarget.Global);

  // With zoom-per-window on, a window zoomed by the built-in commands keeps its
  // own level. Reset applies the configured level to the active window. With it
  // off, reset would write 0 to the setting, so skip it.
  if (win.get('zoomPerWindow', true) !== false) {
    await vscode.commands.executeCommand('workbench.action.zoomReset');
  }
  vscode.window.setStatusBarMessage(`Zoom level ${next} (${Math.round(Math.pow(1.2, next) * 100)}%)`, 1500);
}

function activate(context) {
  context.subscriptions.push(
    vscode.commands.registerCommand('windowZoomStep.zoomIn', () => step(1)),
    vscode.commands.registerCommand('windowZoomStep.zoomOut', () => step(-1)),
  );
}

function deactivate() {}

module.exports = { activate, deactivate };

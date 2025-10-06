const { app, BrowserWindow, nativeImage } = require('electron');
const path = require('path');

app.setName('protron');
app.setDesktopName('protron');

function createWindow() {
  const iconPath = path.join(__dirname, '../assets/icons/256x256.png');
  const icon = nativeImage.createFromPath(iconPath);

  const win = new BrowserWindow({
    width: 1200,
    height: 900,
    icon,
    title: 'Protron',
    autoHideMenuBar: true,
    webPreferences: {
      sandbox: false,
    },
  });

  if (process.platform === 'linux') {
    win.setIcon(icon);
  }

  win.loadURL('https://account.proton.me/login');

  win.webContents.setWindowOpenHandler(({ url }) => {
    win.loadURL(url);
    return { action: 'deny' };
  });

  win.webContents.on('did-finish-load', () => {
    win.webContents.insertCSS(`
      ::-webkit-scrollbar {
        width: 0px;
        background: transparent;
      }
    `);
  });
}

app.whenReady().then(createWindow);

app.on('window-all-closed', () => {
  if (process.platform !== 'darwin') app.quit();
});

package ru.stalker.hub;

import android.content.Context;
import java.io.File;
import java.io.IOException;
import java.util.concurrent.atomic.AtomicBoolean;
import org.libtorrent4j.TorrentInfo;
import ru.stalker.hub.NsGithub;

/* loaded from: classes.dex */
public final class TorrentDownload {
    public static final String NS_ASSET = "ns/NS_OGSR.torrent";
    public static final String NS_HASH = "09d362155cc8554db920a9c30ee952f0ed85438a";
    public static final String NS_MAGNET = "magnet:?xt=urn:btih:09d362155cc8554db920a9c30ee952f0ed85438a&dn=NS_OGSR&xl=33775951872&tr=https%3A%2F%2Fstalker-mobile.ru%2Fannounce&tr=http%3A%2F%2Fretracker.local%2Fannounce&tr=udp%3A%2F%2Ftracker.opentrackr.org%3A1337%2Fannounce&tr=udp%3A%2F%2Fopen.stealth.si%3A80%2Fannounce&tr=udp%3A%2F%2Ftracker.torrent.eu.org%3A451%2Fannounce&tr=udp%3A%2F%2Fexodus.desync.com%3A6969%2Fannounce&tr=udp%3A%2F%2Fexplodie.org%3A6969%2Fannounce&tr=https%3A%2F%2Ftracker.gbitt.info%3A443%2Fannounce";
    public static final String NS_ROOT = "NS_OGSR";
    private final Context ctx;
    private final Listener listener;
    private final File saveParent;
    private final String source;
    private final File stateDir;
    private final AtomicBoolean stop;
    private final boolean verify;
    private volatile String hash = "";
    private volatile String rootName = NS_ROOT;

    public interface Listener {
        void onProgress(Progress progress);

        void onStatus(String str);
    }

    public static final class Progress {
        public boolean checking;
        public long done;
        public long down;
        public int peers;
        public int seeds;
        public long total;
        public long up;
        public int web;
        public boolean webOn;
        public String file = "";
        public int swarm = -1;
    }

    public static void stopSeeding(boolean z) {
    }

    public TorrentDownload(Context context, File file, File file2, String str, boolean z, Listener listener, AtomicBoolean atomicBoolean) {
        this.ctx = context.getApplicationContext();
        this.stateDir = file;
        this.saveParent = file2;
        this.source = str != null ? str.trim() : "";
        this.verify = z;
        this.listener = listener;
        this.stop = atomicBoolean;
    }

    public boolean isMain() {
        return NS_HASH.equals(this.hash);
    }

    public File gameDir() {
        return new File(this.saveParent, this.rootName);
    }

    public void abort() {
        this.stop.set(true);
    }

    public void run() throws Exception {
        boolean z = this.source.isEmpty() || this.source.equals("asset");
        if (z) {
            File file = new File(this.saveParent, NS_ROOT);
            long spaceNeeded = NsGithub.spaceNeeded(file);
            long usable = NsGithub.usable(file);
            if (spaceNeeded > 0 && usable > 0 && usable < NsGithub.RESERVE + spaceNeeded) {
                throw new NsGithub.Fatal(NsGithub.noSpaceText(spaceNeeded, usable, file));
            }
        }
        try {
            TorrentInfo download = P2p.download(this.ctx, z ? P2p.NS : null, this.saveParent, this.stateDir, this.source.equals("asset") ? "" : this.source, this.verify, this.listener, this.stop);
            this.hash = download.infoHash().toHex();
            this.rootName = download.name();
        } catch (NsGithub.Fatal e) {
            throw e;
        } catch (IOException e2) {
            if (!this.stop.get()) {
                throw new NsGithub.Fatal(NsGithub.explain(e2));
            }
            throw e2;
        }
    }
}

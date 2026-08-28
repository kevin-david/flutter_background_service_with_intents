package id.flutter.flutter_background_service;

import static org.junit.Assert.assertFalse;
import static org.junit.Assert.assertNull;
import static org.junit.Assert.assertTrue;

import android.content.Context;

import androidx.test.core.app.ApplicationProvider;

import org.junit.After;
import org.junit.Before;
import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.RobolectricTestRunner;

@RunWith(RobolectricTestRunner.class)
@org.robolectric.annotation.Config(sdk = 28)
public class BackgroundServiceWakeLockTest {
    private Context context;
    private Config config;

    @Before
    public void setUp() {
        context = ApplicationProvider.getApplicationContext();
        config = new Config(context);
        BackgroundService.releaseWakeLock();
    }

    @After
    public void tearDown() {
        BackgroundService.releaseWakeLock();
    }

    @Test
    public void acquiresWakeLockByDefault() {
        BackgroundService.acquireWakeLockIfEnabled(context, config);

        assertTrue(BackgroundService.lockStatic.isHeld());
    }

    @Test
    public void skipsWakeLockWhenDisabled() {
        config.setAcquireWakeLock(false);

        BackgroundService.acquireWakeLockIfEnabled(context, config);

        assertNull(BackgroundService.lockStatic);
    }

    @Test
    public void releasesAcquiredWakeLock() {
        BackgroundService.acquireWakeLockIfEnabled(context, config);

        BackgroundService.releaseWakeLock();

        assertFalse(BackgroundService.getLock(context).isHeld());
        BackgroundService.releaseWakeLock();
    }
}

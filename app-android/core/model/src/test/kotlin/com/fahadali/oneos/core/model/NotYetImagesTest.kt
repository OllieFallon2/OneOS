package com.fahadali.oneos.core.model

import org.junit.Assert.assertEquals
import org.junit.Assert.assertNull
import org.junit.Assert.assertTrue
import org.junit.Test

/** oneos-oneui51 fork: the One UI 5.1 image is recognised and refused, never offered or staged. */
class NotYetImagesTest {
    private val y = Images.ONEUI51_S23

    @Test
    fun keptOutOfEveryOffer() {
        assertTrue(Images.NOT_YET.none { it in Images.ALL })
        assertTrue(Profiles.BUILT_IN.none { p -> p.choices.any { it.imageId == y.id } })
        assertEquals(33, y.sdk)
        assertEquals(SystemFamily.ONEUI, y.family)
        for (h in listOf(y.gzSha256, y.rawSha256)) assertTrue(h.matches(Regex("[0-9a-f]{64}")))
        val sizes = (Images.ALL + Images.NOT_YET).flatMap { listOf(it.gzBytes, it.rawBytes) }
        assertEquals(sizes.size, sizes.toSet().size)
    }

    @Test
    fun pickedFileIsRefusedByName() {
        for (check in listOf(
            ImageFileCheck(y.gzName, y.gzBytes),
            ImageFileCheck(y.gzName, y.gzBytes, y.gzSha256, y.gzBytes),
            ImageFileCheck("system.raw", y.rawBytes),
        )) {
            for (p in listOf(Profiles.S_8550, null)) {
                val r = ImageIdentifier.identify(check, p)
                assertEquals(ImageState.UNKNOWN, r.state)
                assertNull(r.image)
                assertEquals(ImageIdentifier.R_NOT_YET, r.finding.reason)
                assertEquals(Level.BLOCK, r.finding.level)
            }
        }
    }
}

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796055089;
	b=KxXU43sX5UjO/U3gFi7NbINzzFE9OP+gevJgyj+7jbUNWHtAiDpfQg6ecUfFpMWpZOnH
	 F63lQl9twkObk0Jta9Ah6s7yMfx1Gh9TANWZbrxRiIkMbjGeE2yMPycG1CSfUyK4t7l/V
	 gPPbfPtz1MA+S9ZOYVZC4TjYDJUovVkYw52qGaAX+hkYQakLrqP8PUPmddgJvvqSMGrGY
	 ExsaZf60X9QKpf6Y6Vk68HFh+HsA/iuug4CbUfwNjga98vQ3aMTL7HsZNbw8kV8a4G5VY
	 2PnI02dPIFIRV8LvtMSYrnCyGH/Klq6wlk09HZTFF4JbJqVKfNpuhgexujJfeXX4LNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055089;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HL4ginYW9KFpoW5NY2ItieHgBAbV0ZcTjCNvbtXq5UY=;
	b=jinbv7b5wT/9ZRqPS95DrOIRaVjxJYd0MXLhnN0ZBBM8zL3pFSJlWQAPj+zeVRquj3zi
	 84OFM5wC8nok/hvfBR2PGCfEJDeaEbO9d/UdaOKwi7rszpLBKtYZWCabeY3Y8VImf0jgD
	 oVVQlxHhjrDoNQwbTLvFTXDmbKN3zJuKw5PG6My//pKkjdnoa7ntHoP5CJPEH17AIL0Vj
	 gWYXzfxI+UPVu/YBFUdE38fs59Ij5nIt3+PNWF/k7p0ElM/WSC1PEU7my+mazWrwA9Ulm
	 QyncvM0awKp5IotUEwNk3QFOzURZ0Xl0p8ntH33f9iHW8XxYEzbenxsEb5Q+mmdZkMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lists.scylladb.com;
	spf=pass smtp.mailfrom=scylladb.com;
	dkim=pass header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b=gpwdAncQ;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60CD3606A331
	for <io-uring@vger.kernel.org>; Mon, 30 Nov 2026 16:11:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60CD3606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lists.scylladb.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=scylladb.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b=gpwdAncQ
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b87a240de3so13346835a12.1
        for <io-uring@vger.kernel.org>; Mon, 30 Nov 2026 08:11:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lists.scylladb.com; s=google; t=1796055088; x=1796659888; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HL4ginYW9KFpoW5NY2ItieHgBAbV0ZcTjCNvbtXq5UY=;
        b=gpwdAncQH+XaNIiPXeT3YxYcO1d9U1HKe4ausMptav9bwEIe2aE5/QgHecmM+ce8Qc
         4y7P237jKkkFy9mIpU6Gf9wKDOL0R/mVyDOL6Nx7E0ksJjoXFevnKyUsyQTayxpRieha
         XO+8YY0RKAjietnprilJgGOkKoxMlG1OGauli0j1KAKWDb87Jw7VW1K40AVuUYAhoYvi
         R/9ziDDVR9HUBkACbrrZOMC7SiD/kxR6zHWLN0ArMT0nYowz9AOX/sJ8k9w2fame9q6g
         aeQu1NCz3M6gKsiwInnSRGtO3rsar5j5MToimrrBFFbmeH7r0msOkxZkGARGvV+RW92g
         Y9+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796055088; x=1796659888;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HL4ginYW9KFpoW5NY2ItieHgBAbV0ZcTjCNvbtXq5UY=;
        b=YG++tbiF+kKnWtvewHCsi3Oft33D3dOUFCeLWgiOOu1PvDgRdExhoKsYucMFV03bTX
         QwuyKE8vl0NFCHLdqL5P0RbW3z+X8ACt2JJqkdcxggdhRfxm6BbpwcaxzvnAr3EXoEWx
         ENdJVsQSeLUkkmSJoSf0pRumBfQ/fLdZTXdHAygs2BozowGOzfnWU2RFdu3FIWqyYy/i
         BNxUYnnUatZ8BO8pFbAx06Q83e0BDL2cotqzffViF3T5GT+wBRahMzpqTjvrdSFll12K
         ILqLySqJlnriZq5GtdsHPColJFzq1x1VsNrtJ4TQSgD1emqyASCS82faUnsiw+5b/+po
         yElQ==
X-Forwarded-Encrypted: i=1; AL+hErHqZY+sJZEWtURM29qOkJwg4ok4dr5bcye5QwA5lCOTDTz5OOxkaeSeIybA/K/LmL6wnYt3/p7lMQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+ikpfZ+8qEL+RKFXLvj1PrJwEgbeVPjkx9ckJatqR8ik6xr+Jx
	uEvuxoY+vIpIXft6AyjYK4UdfHKp0hZomPIKbf6A68Up/18hEeT6WW2yI+YGk22HMDs8JS1vE7L
	Cq8jF
X-Gm-Gg: AZFdTZeXCpHYQcdVwGFUSMWf3eX+s72MjwI/F9fyJXsd5zAm4iUFUwzFHsoNUhQpyAc
	XZ6hfnVEwnYKu6f8IsMxhVWYGvFdFHRCpEkODRHJd2+R3FVE3YIqPnogVxeAUcLjaQR1Hjq8Nj9
	rjjhXvJOfT/NgR44mvK7FamKOHNZc8hnQSbzd/B+LK0sKqpddTogGGOss3WMgt5ja2Ob/dBi7Do
	xQuhopzx9itPt0EfnclNO9O+lkHgs8Szgpa4cYF5yvkLhsOCRLnevqjVdDPMTGbcZHOK0Ny5KDl
	Nl2O3euTdJ86icU6hjNMl8nVYezCqloqn3HAC+877cRB4ym9ki10gOhCNUg29RAFw4qk8znpxyd
	io7k97FmoonFwqQnS6O0pnW8tnRzf6muNiToM+sOoJjJifPNu9xRcmQn1jLHHDLERRhefy0+TDL
	ww0pb+1ZMvf9frIE794JjWvh+8iH0VgjoNFLBB/ed8Tn5Z0Xx7AEGQLsM0+Xh8VIxx04opa50nA
	/avt1mm0bYCjZ4zoLb1GnVc4NZzVp0OQNWbykmfTG7lVIGYXSWgOZ2hzKsjpRaWd8GA8DiKzuaf
	CBLoQpG2qUFWXa6KIKzE9mBDUvutYegk50FCL4nE3rooFKsBvR3h6COFfw==
X-Received: by 2002:a05:6402:2353:b0:6bb:82a:ec5 with SMTP id 4fb4d7f45d1cf-6bb082a119dmr13720849a12.40.1796055087530;
        Mon, 30 Nov 2026 08:11:27 -0800 (PST)
Received: from avi.scylladb.com ([2a09:bac6:3ac2:1137::1b7:18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4abbd84e661sm61188151f8f.18.2026.11.30.08.11.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:11:27 -0800 (PST)
From: Avi Kivity <avi@lists.scylladb.com>
To: linux-nfs@vger.kernel.org,
	io-uring@vger.kernel.org
Cc: Avi Kivity <avi@scylladb.com>
Subject: [PATCH v1 3/5] nfs: honour IOCB_NOWAIT in nfs_file_direct_write()
Date: Mon, 30 Nov 2026 18:09:44 +0200
Message-ID: <20261130161103.1972677-4-avi@lists.scylladb.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130161103.1972677-1-avi@lists.scylladb.com>
References: <20261130161103.1972677-1-avi@lists.scylladb.com>
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Avi Kivity <avi@scylladb.com>

nfs_file_direct_write() ignored IOCB_NOWAIT and blocked unconditionally
in nfs_start_io_direct(), so it could not be advertised as a non-blocking
write path.  Use nfs_start_io_direct_nowait() instead, mirroring what the
read side already does.

If the mapping still holds pages, refuse with -EAGAIN: the invalidation
that follows the write cannot be done without blocking, and skipping it
would leave a stale page cache behind for buffered readers.

A synchronous kiocb with RWF_NOWAIT gets -EAGAIN as well, since there is
no way to report the result later.  This matches nfs_file_direct_read().

Assisted-by: Claude:claude-opus-5
Signed-off-by: Avi Kivity <avi@scylladb.com>
---
 fs/nfs/direct.c | 20 +++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/fs/nfs/direct.c b/fs/nfs/direct.c
index 736af5cf2f6eb..e265faee5f824 100644
--- a/fs/nfs/direct.c
+++ b/fs/nfs/direct.c
@@ -1111,18 +1111,36 @@ ssize_t nfs_file_direct_write(struct kiocb *iocb, struct iov_iter *iter,
 	}
 	dreq->l_ctx = l_ctx;
 	if (!is_sync_kiocb(iocb)) {
 		dreq->iocb = iocb;
 		nfs_direct_req_set_task(dreq, iocb);
+	} else if (iocb->ki_flags & IOCB_NOWAIT) {
+		/* A synchronous kiocb has no way to report completion later */
+		result = -EAGAIN;
+		nfs_direct_req_release(dreq);
+		goto out_release;
 	}
 	pnfs_init_ds_commit_info_ops(&dreq->ds_cinfo, inode);
 
 	if (swap) {
 		requested = nfs_direct_write_schedule_iovec(dreq, iter, pos,
 							    FLUSH_STABLE);
 	} else {
-		result = nfs_start_io_direct(inode);
+		if (iocb->ki_flags & IOCB_NOWAIT) {
+			result = nfs_start_io_direct_nowait(inode);
+			/*
+			 * The post-write invalidation below cannot be done
+			 * without blocking, so refuse the request rather than
+			 * skip it and leave a stale page cache behind.
+			 */
+			if (!result && mapping->nrpages) {
+				nfs_end_io_direct(inode);
+				result = -EAGAIN;
+			}
+		} else {
+			result = nfs_start_io_direct(inode);
+		}
 		if (result) {
 			/* release the reference that would usually be
 			 * consumed by nfs_direct_write_schedule_iovec()
 			 */
 			nfs_direct_req_release(dreq);
-- 
2.56.1


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796124124;
	b=zdS2Hx3fdQHTJno1FNm4FLxcTuA4XJZVoFEDd+x2lGGhqxTBhD5k2wmVawN9Sg1yiNsQ
	 T+N41rEBxHaCavRZE7Fb3ZxBM+e2fP6CDiziojAjBje5hn2Ox1uIzpfgmrGRliXs/Iy11
	 rxPJVvU134ZalZQVkygg4mpcUInvQv1aNKbZVnLnzek1ts/gLTbfPYTqlDAODQ6+2EsUV
	 PdTqZiEvIb7+f6k6XObufarejSdIT2wXeU7BZXelzQfri6NgGNOeQgebQeHEqHMsph5qo
	 p+JQAiuOzIyVbgFE+Y8RKuWTSMpgq6a9tgjEhLZMBHpRFsHH/0dMJRf2YpnvhlmJDQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124124;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nFOi4zwW3bfVYVdXZoXjRSngjxlUbfQ5Itz8e16Cpmw=;
	b=cWY11Wk28jrDWOr2ss4Jc2gyrdkmj6xQeaiTwq4Ycq5t4zAJp8PdBjc7DZ4loaiLuZE7
	 1PTX1cmf5Rdw78hFCFLGx5B1NUVFn7iYtxly/OZzzut62XiZB6daiJLik+tRv3hG9zPIT
	 iVCJUUTDDawyyx4aecnYGPZ85FMIVfPRREqXocG3BvfzCuONIoFw1F0rs7Szsefqw8/e7
	 bXxl4mF0PUrVUl/gAKyITK6Fo6p2eSMQiuASRaX9iqfJzrXEsp7EIPliBEXk0lkSOgLxj
	 p3CynYCeSdY0XU6GK+A2qXJa4jDfaX9SyoLlExukzWx8Vnjlc6UalEeQIoI0s+KfFWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lists.scylladb.com;
	spf=pass smtp.mailfrom=scylladb.com;
	dkim=pass header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b=DjH2ijpA;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43105606A32F
	for <io-uring@vger.kernel.org>; Tue,  1 Dec 2026 11:22:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43105606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lists.scylladb.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=scylladb.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b=DjH2ijpA
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so6337203f8f.0
        for <io-uring@vger.kernel.org>; Tue, 01 Dec 2026 03:22:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lists.scylladb.com; s=google; t=1796124123; x=1796728923; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nFOi4zwW3bfVYVdXZoXjRSngjxlUbfQ5Itz8e16Cpmw=;
        b=DjH2ijpAsBQJ4704pSLT4z64o+yUXTEh846tLgvVRKhvbAhEKPLtUsyoHmOkSvrX03
         qNnQVeEd36stpwti8DSsHF2tHybLVRef5og68RG/lRzugmOMa38nE3nlO5OlsqhahfCo
         70sYJfs9wfclKdq46See8ICJfUhuFCcjyOpP85rYl0yIbHWAyDcbOZ9w2E/23LqnbX/D
         b34MCyKAznCyu7vuI9uJ+nyCUHnZf7HKiG4KXaC294yRfIFKCB7VYlMYm85bqu6uB83q
         MhECnqmSvNI2v9AsI7MQMQXz3/sG1j7W7xpsOkbJZNYgMedJiAQBvEu797tcA4JEePsB
         620Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796124123; x=1796728923;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nFOi4zwW3bfVYVdXZoXjRSngjxlUbfQ5Itz8e16Cpmw=;
        b=j3mO+DuODGD2i0YXh/e3K8P/t3cd0lOXISKL6boy1hjnwuhS3v+Uhcz0ZjC+wrJtWE
         qYxWe7oJVILFeg5sFIMrVc4FBfXMXjg3E2ngPZwM4qYkh1+SHl3Ne1p74cNiDP3/+D07
         +h9syxGvtLs12YZ+qHbna2Cc5qewcHKlVx7mQZtsYveNWmJtyL3NVS47wtsgJGs//V5c
         2EEchKJaSxHKrrzVj3ogrvHVROM0m+0IRChVHcsPpy90sE+5StqXTklS8P5/gERGAuA+
         5vLP3OruelWG0iWcLLxo7SWFj+/eD9O/X2Ys+4OJA7HzNCRd+mRUkMOihAfFz2s+7tlB
         SJUg==
X-Forwarded-Encrypted: i=1; AL+hErHZjfpTi/2pjZ1Pwpr8yzW4MiFaWR5Ni3+i+8r7ItSudryn+SeW68bbVfsac31XYkjy0anTKaoeMA==@vger.kernel.org
X-Gm-Message-State: APuU4Z83pEbdPrOrJ3OyiAahxmsXG7JcWqbWpXZamxvoZM5iilH8fnjz
	msQf2AE3DKZzNqk325+GNKtUjAWYO5yYDmmcN7luMqWYc8b53VnKrVOM+pq/EJMeyOfYOt+fJEh
	DXDfG
X-Gm-Gg: AZFdTZfoNz9VJlhi1HgPrgWWndArxR5qpGF1vyp/XDkvyxQqj+5pxbpzRlgA/npjCGQ
	Z3bqYOSKP/6Ujp//q/WfHFaeuMORrU995nIGxz6vCr5Wy5gJ3xagsR8Io4GUJLBwOvDK2nD6iiv
	ku4n8J6epNjJQS9zle+TQ60rHT/Q7gEGZJTQPh+rxsjY7QE2wXWXlwmgObFV1SM78wU4f1B0aHZ
	yIr4gUR3aYxlsjTNg3L4qr0aJMjxFXUoHbHu0NAqlpYKZd5I3mGznkmAhG9olnOmor/bEOxBfY+
	6lrsF7byh0sQqSQP/rG/WpgjNPjLYIDh2sGMD3RDJ9a5rYGzz0wZMGwyIjk8LHcEvPgjPThK3AO
	HbLQ0/fOob8Vca0iLgPjZQhMmiR0MT8iNL2rTreFX6Kk/Zy3PCLi2zemije9nuWGCOT+IYmWGNd
	OZ7Ar0PZQcU/n/xLCCRQXIIWeR3bv24o13I670wphSRVWuf8u+qx7x3aU8//LLQsmILv6Dg0203
	G7dlrKtgw9+v5g0u/TZRKsL69URMp0ewEEqtUjXXqOMsIEEA+6uSaiZ/inS4L7+oV+ESQS9t+cT
	7dNi0sr4+1SvsKy+gGDmuA8lWXRuLJNDkRQ9HPgM5Cvdel3VcLnIAJwTTw==
X-Received: by 2002:a05:6000:178f:b0:4a3:d77e:4659 with SMTP id ffacd0b85a97d-4ac37756993mr70569192f8f.6.1796124122600;
        Tue, 01 Dec 2026 03:22:02 -0800 (PST)
Received: from avi.scylladb.com ([2a09:bac6:3ac2:1137::1b7:18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b110c3csm67625054f8f.36.2026.12.01.03.22.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:22:02 -0800 (PST)
From: Avi Kivity <avi@lists.scylladb.com>
To: linux-nfs@vger.kernel.org,
	io-uring@vger.kernel.org
Cc: Avi Kivity <avi@scylladb.com>
Subject: [PATCH v2 5/6] nfs: advertise FMODE_NOWAIT on writable files
Date: Tue,  1 Dec 2026 12:37:18 +0200
Message-ID: <20261201103843.2855815-6-avi@lists.scylladb.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201103843.2855815-1-avi@lists.scylladb.com>
References: <20261201103843.2855815-1-avi@lists.scylladb.com>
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

FMODE_NOWAIT was only set on read-only files, and only by
nfs_file_open() - nfs4_file_open() never set it at all, so on NFSv4
mounts even read-only files did not get it.  io_uring gates
REQ_F_SUPPORT_NOWAIT on this flag, so every read and write on an
O_DIRECT NFS file was punted to an io-wq worker before the request ever
reached NFS.

Now that nfs_file_direct_write() honours IOCB_NOWAIT, set the flag
regardless of the access mode from all three open paths:
nfs_file_open(), nfs4_file_open(), and nfs_atomic_open().  The last one
matters because on NFSv4 a file opened with O_CREAT goes through
->atomic_open() and never reaches nfs4_file_open(); without it every
newly created file would still lack the flag.  The buffered write path
returns -EAGAIN instead of warning; move that check below the O_DIRECT
dispatch so direct writes are not caught by it.

pNFS is excluded.  pnfs_update_layout() is reached from ->pg_init() in
the submission loop and blocks - on NFS_LAYOUT_DRAIN, on a pending
layoutreturn, and on the LAYOUTGET RPC itself - so claiming NOWAIT there
would only move the stall into the io_uring submitter.  Making that path
non-blocking needs a nowait flag plumbed through pnfs_update_layout() and
the layout drivers, which is left for later.

Assisted-by: Claude:claude-opus-5
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Avi Kivity <avi@scylladb.com>
---
 fs/nfs/dir.c      |  4 ++++
 fs/nfs/file.c     | 24 ++++++++++++++++--------
 fs/nfs/nfs4file.c |  3 +++
 fs/nfs/pnfs.h     |  5 +++++
 4 files changed, 28 insertions(+), 8 deletions(-)

diff --git a/fs/nfs/dir.c b/fs/nfs/dir.c
index 49437037f948d..a3089cbdc1cf2 100644
--- a/fs/nfs/dir.c
+++ b/fs/nfs/dir.c
@@ -42,10 +42,11 @@
 
 #include "delegation.h"
 #include "iostat.h"
 #include "internal.h"
 #include "fscache.h"
+#include "pnfs.h"
 
 #include "nfstrace.h"
 
 /* #define NFS_DEBUG_VERBOSE 1 */
 
@@ -2209,10 +2210,13 @@ int nfs_atomic_open(struct inode *dir, struct dentry *dentry,
 			break;
 		}
 		goto out;
 	}
 	file->f_mode |= FMODE_CAN_ODIRECT;
+	/* See the FMODE_NOWAIT comment in nfs_file_open() */
+	if (!pnfs_enabled_sb(NFS_SERVER(dir)))
+		file->f_mode |= FMODE_NOWAIT;
 	if (test_bit(NFS_CONTEXT_O_DIRECT, &ctx->flags)) {
 		file->f_flags |= O_DIRECT;
 		open_flags |= O_DIRECT;
 	}
 
diff --git a/fs/nfs/file.c b/fs/nfs/file.c
index 38f830a6467c9..8e119b55577d9 100644
--- a/fs/nfs/file.c
+++ b/fs/nfs/file.c
@@ -71,12 +71,22 @@ nfs_file_open(struct inode *inode, struct file *filp)
 		return res;
 
 	res = nfs_open(inode, filp);
 	if (res == 0) {
 		filp->f_mode |= FMODE_CAN_ODIRECT;
-		/* flag NOWAIT on read-only files only */
-		if (!(filp->f_mode & FMODE_WRITE))
+		/*
+		 * Both nfs_file_read() and nfs_file_write() honour IOCB_NOWAIT:
+		 * the O_DIRECT paths make a genuine non-blocking attempt, and
+		 * the buffered paths report -EAGAIN.  Without FMODE_NOWAIT
+		 * io_uring punts every request on a writable file to an io-wq
+		 * worker before it ever reaches us.
+		 *
+		 * pNFS is excluded: issuing an I/O for which no layout segment
+		 * is cached requires a synchronous LAYOUTGET, and there is no
+		 * way to ask for that without blocking yet.
+		 */
+		if (!pnfs_enabled_sb(NFS_SERVER(inode)))
 			filp->f_mode |= FMODE_NOWAIT;
 	}
 	return res;
 }
 
@@ -743,23 +753,21 @@ ssize_t nfs_file_write(struct kiocb *iocb, struct iov_iter *from)
 	errseq_t since;
 	int error;
 
 	trace_nfs_file_write(iocb, from);
 
-	/*
-	 * FMODE_NOWAIT is not set for writable files
-	 */
-	if (WARN_ON_ONCE(iocb->ki_flags & IOCB_NOWAIT))
-		return -EAGAIN;
-
 	result = nfs_key_timeout_notify(file, inode);
 	if (result)
 		return result;
 
 	if (iocb->ki_flags & IOCB_DIRECT)
 		return nfs_file_direct_write(iocb, from, false);
 
+	/* NOWAIT is only supported on direct writes */
+	if (iocb->ki_flags & IOCB_NOWAIT)
+		return -EAGAIN;
+
 	dprintk("NFS: write(%pD2, %zu@%Ld)\n",
 		file, iov_iter_count(from), (long long) iocb->ki_pos);
 
 	if (IS_SWAPFILE(inode))
 		goto out_swapfile;
diff --git a/fs/nfs/nfs4file.c b/fs/nfs/nfs4file.c
index 9a434f5dda8d3..1cbb4160377c3 100644
--- a/fs/nfs/nfs4file.c
+++ b/fs/nfs/nfs4file.c
@@ -89,10 +89,13 @@ nfs4_file_open(struct inode *inode, struct file *filp)
 
 	nfs_file_set_open_context(filp, ctx);
 	nfs_fscache_open_file(inode, filp);
 	err = 0;
 	filp->f_mode |= FMODE_CAN_ODIRECT;
+	/* See the FMODE_NOWAIT comment in nfs_file_open() */
+	if (!pnfs_enabled_sb(NFS_SERVER(inode)))
+		filp->f_mode |= FMODE_NOWAIT;
 	if (test_bit(NFS_CONTEXT_O_DIRECT, &ctx->flags))
 		filp->f_flags |= O_DIRECT;
 
 out_put_ctx:
 	put_nfs_open_context(ctx);
diff --git a/fs/nfs/pnfs.h b/fs/nfs/pnfs.h
index ce98fe5264acd..13b4ee7c6febb 100644
--- a/fs/nfs/pnfs.h
+++ b/fs/nfs/pnfs.h
@@ -908,10 +908,15 @@ static inline void set_pnfs_layoutdriver(struct nfs_server *s,
 
 static inline void unset_pnfs_layoutdriver(struct nfs_server *s)
 {
 }
 
+static inline int pnfs_enabled_sb(struct nfs_server *nfss)
+{
+	return 0;
+}
+
 static inline int
 pnfs_commit_list(struct inode *inode, struct list_head *mds_pages, int how,
 		 struct nfs_commit_info *cinfo)
 {
 	return PNFS_NOT_ATTEMPTED;
-- 
2.56.1


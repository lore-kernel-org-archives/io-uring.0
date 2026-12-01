Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796124119;
	b=a5KLY1ju0QfT/og9mcSYnWz+AlhCnlgA4xlsAi+xlvAgsHYcTEG/eSPysB39ka3iK0U7
	 HOe5Jt7YgIBE3XHWEoFKdbXY3zSUdr+aKEOZNSuTw5+I3sCb3CqwCMqPw9al32Ab3wtb5
	 ewZ5V7fzvWqSZohEDotTpPnwud/PtAjovjsiXlXaeGXJ+YI6EeVxkB3GI5bmVAnOAqkpp
	 XpiQynG9k7g+PwvUyPCIEb69nxALlpPCPp2wr7M3ZxKespe+6FPECTr9I7EdpMIqPbZWn
	 w/JvNFrNNeq3deXxetr+eeW90ai8zdrXsCxOykf33HdC2Rd1k0tW9xAykAKKhM+vPkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124119;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IFRECzHJF+BwRQm07NM7ACWjldrDB2SLFc/TfgFP4eM=;
	b=GqRj3tv+GkICxkisbWsLiE2dUNHz5VgHijbeeTpV9XtonmBs1afis3QKs1vnCU0uiDAT
	 HwhNk+YF/1tzF5HfKcKIeDiADHgLwWo6L1Jh2kjxol8L9M84PuCwn62hsHH5Uz7ywZGY2
	 tHBIqp8li1tVgBg9BZ1XqO8NECHQy6rNyHIBnNXESA1F83T1zGUnOHPisFHsk5Flo6Z3Z
	 E/KQ8a7ooxCKKZ8gK29VB8CYaMmRGUN3cDs4dXozjp23ixxT9oVT80lw/cYLphGS62d4H
	 ewLSStmDiHR+86OwrrmxHgAUaTdjf1h+EYjICSNjKdFeCP9SHrdNptJhHXnZTuCZqLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lists.scylladb.com;
	spf=pass smtp.mailfrom=scylladb.com;
	dkim=pass header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b=dwDo4CvW;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C097606A320
	for <io-uring@vger.kernel.org>; Tue,  1 Dec 2026 11:21:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C097606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lists.scylladb.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=scylladb.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b=dwDo4CvW
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so9818631f8f.0
        for <io-uring@vger.kernel.org>; Tue, 01 Dec 2026 03:21:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lists.scylladb.com; s=google; t=1796124118; x=1796728918; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IFRECzHJF+BwRQm07NM7ACWjldrDB2SLFc/TfgFP4eM=;
        b=dwDo4CvWBOTlQTqhpT8+9HfVm65mKm8hNfxTXHe+zVVJHfQFXTlGzMkQ4d7ACTNVy9
         WNaIGw7ZcGLAcsN5x8obF1sOu41kbhKm2q1iAZ6iO1vE7D+RObq2kTnR8wm61IkTeRLX
         w1ftASDN86j6+2vq4hyVIYgWJCgDDPb6C2oSGVTbkC2dfyY1UpMe3o/CvGusOH+fINHo
         LKFx5geSC8sSZYIe4VDAX06uCnBTEAFa1NHJGY3+QwtT1jxYHa7a35zefBInNwCo1KrX
         O9jz7tLh29c00kVxuE/veJ2cSAFZ6WRMLmwObJL6QvrQx3yjjTKnosNFtprc6GazKwQb
         ojGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796124118; x=1796728918;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IFRECzHJF+BwRQm07NM7ACWjldrDB2SLFc/TfgFP4eM=;
        b=AHNFKMGQpOCo6HYrVgQaFTbxA8d4hGUchY3UlQMWWajT2idajRjjPgOr0ws5/jNr/T
         pGOVtXop9rTl+kTeOxS1I97BulyaLPF4R+FA2GYNAGnpzoC51NCRDOzGJoGKUxpy8kcY
         1LEj6AEAQPfXo4m/I13ERzhaBxbuPdurxYOUAEjqtbqIAyijw2YHb7u3dNC2D3to3vEX
         gHXd4JQOmAHM0hdW4pRkKwPME5zBTwtByNBR2lsj85hJS4y8c2sJNc2vS7+vZG0GsvqG
         riL6cYOvHg9DdHQC8CZzNsQ7jc4KybupaoAZa40POvlcosSLQlqVX44GGKTp3M46UTyP
         6N/A==
X-Forwarded-Encrypted: i=1; AL+hErFu7wfg6ru+1WtiZC5c/XPr5dAs3JfkMIijgGJwe1RpFP+kw1hM4EHiIpsZLJ8h/Sx6uypbYPaoGQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+6pUZxFfX1/wQKr+1GOIFbLWJOTh2E92XLGbQ5Z6UxlXSTGoqO
	xcW7xkukOMQTh4Wfwtje/k0WJsWaecUyVv94IoZdd+rV0RrbyWlo5IBLe7LD0q8HDFw=
X-Gm-Gg: AZFdTZdL/VDD0k6L1lNlhrlj6vjOkKX+XHhnsuZWTuCmCSvYfhrsroS6F5BoEBvmwP4
	HNvjpRHQBXQ5kgk0wWxwzfa+7IDJ1aLZs94cRzsH0TYwjktwyvOZKwkU0bwkz5lxrJurtphAXnD
	kOBqmtqGimMKoz5tXVt7ZIeIPZP1c2/3PWsfbGhDFRcu3iKBtq2vG84/FQ3/JkLKl6tP59d2JOL
	58o6MAFa0iuYXhDGWl7G2nJT0xJM5nexP2bxzaFaeNZrqXEo03Lhzn2I50Sp9g9WIdqjrijxFfi
	cnYwMIfn9oll8wjRDyIqwuMKTXVB6wRSeyuCIQuD8y5NyZLK88fQDCmC3ZR1mn/YkoErbUgX1et
	h1T4fTLyGdcCKFWrUSRVPrx596qRX2kS/9io1Gi20g+TQy4UlwfG1WuDy56mBgn337CfuAr8RY7
	sAq4hNphB7dgM+Tyk6kn4O0z+YToSCxKglXehGA6i0iScz/rjB+yR6/LACS82mp+N9f3hwaIooZ
	OqDZYR+x4B16SChy+AXpy57sjXjLLhAKXggWNcLCsmxFgfyhMXngCmmsWVP7vWTwNZn8wYwlQPb
	SvGKktlGGZ/ZhBqoSe4/xWTXlEBRQNWDA81epB8sLBHgoGW9z5WeLfvk1Q==
X-Received: by 2002:a05:6000:4809:b0:4c6:5d10:b9fd with SMTP id ffacd0b85a97d-4c65d10c9e2mr11201612f8f.30.1796124117694;
        Tue, 01 Dec 2026 03:21:57 -0800 (PST)
Received: from avi.scylladb.com ([2a09:bac6:3ac2:1137::1b7:18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b110c3csm67625054f8f.36.2026.12.01.03.21.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:21:57 -0800 (PST)
From: Avi Kivity <avi@lists.scylladb.com>
To: linux-nfs@vger.kernel.org,
	io-uring@vger.kernel.org
Cc: Avi Kivity <avi@scylladb.com>
Subject: [PATCH v2 1/6] nfs: complete direct writes inline when nothing is left to do
Date: Tue,  1 Dec 2026 12:37:14 +0200
Message-ID: <20261201103843.2855815-2-avi@lists.scylladb.com>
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

nfs_direct_write_complete() unconditionally hands the tail of every
direct write to nfsiod, costing a workqueue wakeup per request.  The
detour is only needed when there is real work left: a COMMIT to send or
writes to resend.  Both of those need a sleepable context, but the
terminal case does not - it only zaps the mapping and runs the
completion, neither of which can block.

Split the tail out of the workqueue callback as nfs_direct_write_finish()
and take the short cut when dreq->flags is zero and the commit lists are
empty.  Since the RPC completion already runs in process context this
finishes the request on the spot.  The commit list check keeps us honest:
dreq->flags can be left at zero on an error path that still marked
requests for commit, and skipping nfs_direct_write_clear_reqs() there
would leak them.

For aio this removes workqueue involvement from direct writes entirely,
as aio_complete_rw() is happy to post the event from any context.

Assisted-by: Claude:claude-opus-5
Signed-off-by: Avi Kivity <avi@scylladb.com>
---
 fs/nfs/direct.c | 47 +++++++++++++++++++++++++++++++++++++++++++++--
 fs/nfs/pnfs.h   | 14 ++++++++++++++
 2 files changed, 59 insertions(+), 2 deletions(-)

diff --git a/fs/nfs/direct.c b/fs/nfs/direct.c
index a3c6e8f4ea06a..9531bb1a00b8b 100644
--- a/fs/nfs/direct.c
+++ b/fs/nfs/direct.c
@@ -735,13 +735,17 @@ static void nfs_direct_write_clear_reqs(struct nfs_direct_req *dreq)
 		nfs_release_request(req);
 		nfs_unlock_and_release_request(req);
 	}
 }
 
-static void nfs_direct_write_schedule_work(struct work_struct *work)
+/*
+ * Tail of a direct write.  Must run in a context that may sleep, since it can
+ * take the commit mutex and issue further RPC calls.  It does not wait for
+ * those calls to complete.
+ */
+static void nfs_direct_write_finish(struct nfs_direct_req *dreq)
 {
-	struct nfs_direct_req *dreq = container_of(work, struct nfs_direct_req, work);
 	int flags = dreq->flags;
 
 	dreq->flags = 0;
 	switch (flags) {
 		case NFS_ODIRECT_DO_COMMIT:
@@ -755,13 +759,52 @@ static void nfs_direct_write_schedule_work(struct work_struct *work)
 			nfs_zap_mapping(dreq->inode, dreq->inode->i_mapping);
 			nfs_direct_complete(dreq);
 	}
 }
 
+static void nfs_direct_write_schedule_work(struct work_struct *work)
+{
+	struct nfs_direct_req *dreq = container_of(work, struct nfs_direct_req, work);
+
+	nfs_direct_write_finish(dreq);
+}
+
+/*
+ * Is anything still sitting on this request's commit lists?  Only called once
+ * the final reference has been dropped, so the counters cannot change under us
+ * and no locking is needed.
+ */
+static bool nfs_direct_has_commit_reqs(struct nfs_direct_req *dreq)
+{
+	struct nfs_commit_info cinfo;
+
+	if (atomic_long_read(&dreq->mds_cinfo.ncommit) != 0)
+		return true;
+	nfs_init_cinfo_from_dreq(&cinfo, dreq);
+	return pnfs_ds_has_commit_reqs(&cinfo);
+}
+
 static void nfs_direct_write_complete(struct nfs_direct_req *dreq)
 {
 	trace_nfs_direct_write_complete(dreq);
+
+	/*
+	 * dreq->flags is stable here: this is the final reference, so no other
+	 * I/O against this request is outstanding.
+	 *
+	 * A zero value means there is no COMMIT to send and no write to
+	 * resend.  If the commit lists are empty as well then nothing is left
+	 * that can block, so finish in the RPC completion context rather than
+	 * paying for a round trip through nfsiod.  This is the common case for
+	 * a direct write.
+	 */
+	if (dreq->flags == 0 && !nfs_direct_has_commit_reqs(dreq)) {
+		nfs_zap_mapping(dreq->inode, dreq->inode->i_mapping);
+		nfs_direct_complete(dreq);
+		return;
+	}
+
 	queue_work(nfsiod_workqueue, &dreq->work); /* Calls nfs_direct_write_schedule_work */
 }
 
 static void nfs_direct_write_completion(struct nfs_pgio_header *hdr)
 {
diff --git a/fs/nfs/pnfs.h b/fs/nfs/pnfs.h
index 2774d4adf4c31..ce98fe5264acd 100644
--- a/fs/nfs/pnfs.h
+++ b/fs/nfs/pnfs.h
@@ -653,10 +653,18 @@ pnfs_recover_commit_reqs(struct list_head *head, struct nfs_commit_info *cinfo)
 
 	if (fl_cinfo && fl_cinfo->nwritten != 0)
 		fl_cinfo->ops->recover_commit_reqs(head, cinfo);
 }
 
+static inline bool
+pnfs_ds_has_commit_reqs(struct nfs_commit_info *cinfo)
+{
+	struct pnfs_ds_commit_info *fl_cinfo = cinfo->ds;
+
+	return fl_cinfo && fl_cinfo->nwritten != 0;
+}
+
 /* Should the pNFS client commit and return the layout upon a setattr */
 static inline bool
 pnfs_ld_layoutret_on_setattr(struct inode *inode)
 {
 	if (!pnfs_enabled_sb(NFS_SERVER(inode)))
@@ -953,10 +961,16 @@ pnfs_scan_commit_lists(struct inode *inode, struct nfs_commit_info *cinfo,
 static inline void
 pnfs_recover_commit_reqs(struct list_head *head, struct nfs_commit_info *cinfo)
 {
 }
 
+static inline bool
+pnfs_ds_has_commit_reqs(struct nfs_commit_info *cinfo)
+{
+	return false;
+}
+
 static inline int pnfs_layoutcommit_inode(struct inode *inode, bool sync)
 {
 	return 0;
 }
 
-- 
2.56.1


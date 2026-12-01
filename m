Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796124125;
	b=0GlL7gym5qF1unxeVS4O49KOuf/I2K0HolSya2hvNYf6Ijaj6WjKA2DFTdxkSH8Zbz5h
	 wYKq4jD9hwEVycwk530bxMyeYbIaba6cEn2yBY3pobCDrcd4fvpGSw1gbDrFsxSBOU9Ks
	 vUUre73Kv4vnjiAfaZJ6r9MLq/uItLJDqj5ZJnb5kC3cEm9W2V3Vbi7UrmMjVYFl4WyvD
	 pAV8W9oLr3m4eYah7dfie8YhsX28q6heZY+eulJimXuI3OyrpfTJUZbDsbrRCBWYbYMUc
	 rlIk5cR+k3gAVqpJ+qNjYtlTWqnrigpxHm1x8jf2uEAaySEky538WQS/x2outSUz9ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124125;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Cuo7ik8Dm3INmc5Eey3HB3JXslqAEmSmVqTHzfP3e0c=;
	b=DXjQcOONKJOPsI4mP6La8pLUot4ew0Y3cjFS8HUrxAxSowEP+WDLBlLPHxtWYCEQCs85
	 AOaTso1Um4wXcnJGJcrju1QN9Ee7IEOLtbszyYxSfBGH104/dJ8N1nSK1hwb8p4R2nYOt
	 G4CtqYHyq37RPBc8l6drsNwn5jaBYal+9lwfNT56fSv9guu/MuHWQS7xX0n03bmTwQ6/n
	 JSaXargbL4QJWlOIbbUxNkkynIvzIXs8+ohCurelAQh77QwbQT801XeVvW1csLHAXLZlf
	 IfyaLsz167bg3mJPk5ogU1jVnzgk+GQw6pFJHdAhKIB+IFxRlMp1tX9P+gGsKa0CA7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lists.scylladb.com;
	spf=pass smtp.mailfrom=scylladb.com;
	dkim=pass header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b=WosHa7Bi;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BBC8606A32F
	for <io-uring@vger.kernel.org>; Tue,  1 Dec 2026 11:22:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BBC8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lists.scylladb.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=scylladb.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b=WosHa7Bi
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-48e09aa5264so6790627f8f.2
        for <io-uring@vger.kernel.org>; Tue, 01 Dec 2026 03:22:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lists.scylladb.com; s=google; t=1796124124; x=1796728924; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cuo7ik8Dm3INmc5Eey3HB3JXslqAEmSmVqTHzfP3e0c=;
        b=WosHa7BinVATOrB75f4VYFbeBOjw137qlhO6WugEbbFclKUjxedELPqq8qhxV1s3au
         V01Y8LFdIVA/WkO0Cp+5Ev8ySzQxcE/WDI24U5Mg04253kPDrxV6BBEDWIwtVZSCk92+
         DD9ZTwDC2kYqePnGK4VV8phQSau08PNbkbh9clT0E942BalaP9MGGDO9JM3CRkSOYZoG
         WlaAC/DVOurY3hThnW5O5/8wem5CYHDtan33hsZEKWbFtkoHf7WlMCiqtNdfvSBZNgt9
         apN6G8Pqo3axUKQKfM6NIc8WiPtMuAKzESAFRD75XNkCSs9tJGmNLY4P17ODW6MHJedK
         e0yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796124124; x=1796728924;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Cuo7ik8Dm3INmc5Eey3HB3JXslqAEmSmVqTHzfP3e0c=;
        b=jxyhfbPCB6L2BTpMTS/N5jS8O/WUQcSOOCRSbPaMVppMM+lFvElJbmkFihI9dUsXT8
         kwHNeSiL0mrNOkxu6sXN3sye65m3PUC9cRQ2zUHw9MNb6z0FbKb7c+eBpvQFY0wJdMIb
         Evm1HhzXjF5IYfNSoDeWPmjnSMNi5w+gI9b4dfZQ/tCrYEGNOYMTTx+f4EVA6H4jG1tU
         iS7heUsaEvJlWMy/GdJmVO/pLaH0HbTbgEq498kP5Z92klUJRer2UqSsuHAsNClPyM+m
         +e1str+rSzk//OEupSZGEfiDDubWkIn7ia7jRDjjvIWjoBxBeE7DXpEHtYzeNEzdW5QH
         MCdg==
X-Forwarded-Encrypted: i=1; AL+hErFg4mrhAQR6zSB3rfB//e0RABTXYuFAPpQFIZx+EBtCX1seamFXUU3OAc93m65taH+A2WM602ybNA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/6OaKZAeZdsksnK7NR8orGdjdh1PBIqwvBtYcIu+tfC8/0vwrR
	hobow4kY015fdGCAr/X9tKKb/uiek/05NQ+Qzhjm8YEub+YYEuDFagSTZlkKp4I4y6rBnmxgTIU
	/jfne
X-Gm-Gg: AZFdTZe/qIF3YsbMFvJgSX62I/Edy0r+iI7iTY9wQjHoAuI1jU6ohNqOPfZbEcObZDE
	1FyYtFAXJb7uMs+25Pq7LhWzCZmbIbtECttqP0uHE0jwnK2gMA/GrYpsq3vWouljdJBWRIhrGOK
	7jLNaBTnuzAnk8ZUE0SbsztIyRPAa85EJ6QvDWdPq+hduRVXPCq7uQ4GeVgieqUiJid0+HXm85w
	DtzuglU5ixQNiz7UqyU9FC6aqrjM80oS1rDpyoTzFrcPdIhewWOuSfzNn81bl+jEqy8SfO2aLlD
	cORAv69dHHt9oTtS4XAb62nC7OPbURm5/BFUTeY/PjoYTKLuQBLDaz1+xFlBPO59ToW79ypBHTW
	n+wq8hOzayciuRELdNnl2BRGvAdP3mvM1NESuJv2CYnSC57gb/Wsv8JgIItGnxmjSefpBXpv+/z
	cbyRwRmoLAaNbZtgnLvcyr63La+s+tvCsJKisPRkASMiD9XvdpfhkReB79z2IQkph4Ka4BHOaVL
	483NmleOZkkztDRXP/BHuIs/vVJpff+ocv0Jfm1JnyH01rpYZ8kLT7hRqY9jDrhIyLTdCq9Ozcc
	bdWluA0mbkt+gVTkNviOU3IrtDmN3PZ9QsFCEbTa5MbFfXbRTw/euj3glw==
X-Received: by 2002:a05:6000:2303:b0:4c6:5d10:b9d7 with SMTP id ffacd0b85a97d-4c65d10bdf3mr12541010f8f.53.1796124123796;
        Tue, 01 Dec 2026 03:22:03 -0800 (PST)
Received: from avi.scylladb.com ([2a09:bac6:3ac2:1137::1b7:18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b110c3csm67625054f8f.36.2026.12.01.03.22.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:22:03 -0800 (PST)
From: Avi Kivity <avi@lists.scylladb.com>
To: linux-nfs@vger.kernel.org,
	io-uring@vger.kernel.org
Cc: Avi Kivity <avi@scylladb.com>
Subject: [PATCH v2 6/6] nfs: set FOP_DIO_PARALLEL_WRITE
Date: Tue,  1 Dec 2026 12:37:19 +0200
Message-ID: <20261201103843.2855815-7-avi@lists.scylladb.com>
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

NFS direct writes take inode->i_rwsem shared, via nfs_start_io_direct(),
so they already run in parallel against a single inode.  Without
FOP_DIO_PARALLEL_WRITE io_uring hashes any O_DIRECT write it has to punt
onto a per-inode work queue, needlessly serialising them.

Assisted-by: Claude:claude-opus-5
Signed-off-by: Avi Kivity <avi@scylladb.com>
---
 fs/nfs/file.c     | 2 +-
 fs/nfs/nfs4file.c | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/nfs/file.c b/fs/nfs/file.c
index 8e119b55577d9..0259c3a07f72b 100644
--- a/fs/nfs/file.c
+++ b/fs/nfs/file.c
@@ -1015,8 +1015,8 @@ const struct file_operations nfs_file_operations = {
 	.lock		= nfs_lock,
 	.flock		= nfs_flock,
 	.splice_read	= nfs_file_splice_read,
 	.splice_write	= iter_file_splice_write,
 	.check_flags	= nfs_check_flags,
-	.fop_flags	= FOP_DONTCACHE,
+	.fop_flags	= FOP_DONTCACHE | FOP_DIO_PARALLEL_WRITE,
 };
 EXPORT_SYMBOL_GPL(nfs_file_operations);
diff --git a/fs/nfs/nfs4file.c b/fs/nfs/nfs4file.c
index 1cbb4160377c3..bdb8012f3d2e9 100644
--- a/fs/nfs/nfs4file.c
+++ b/fs/nfs/nfs4file.c
@@ -459,7 +459,7 @@ const struct file_operations nfs4_file_operations = {
 	.fallocate	= nfs42_fallocate,
 	.remap_file_range = nfs42_remap_file_range,
 #else
 	.llseek		= nfs_file_llseek,
 #endif
-	.fop_flags	= FOP_DONTCACHE,
+	.fop_flags	= FOP_DONTCACHE | FOP_DIO_PARALLEL_WRITE,
 };
-- 
2.56.1


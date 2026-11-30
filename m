Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796055092;
	b=jnf+kPwdIg4MKILSa4W9qSFy1sbyyqt+3U9ZQFX9Ia/gFzlGIrUV9e4Cfktieg2rdPXT
	 HO6q1rAVsnQ40GUFJpwez3/6TUCyDbDKdwwFqOUBI+VBl3c9dq0+FEEYmNf0gh0MeFI5g
	 8Zevr5/h73hoA80qApLuyflsZi5w/fJnKElDBPjBRLol/15NPbrfQi+2ZiFLj7l29RpCk
	 P0vozKUvhXiST7FCHE9xxXELVxUfM1xVT4f+5eQecgg0RF6etaw8lNQ9m4apBJsgYAUHV
	 2WM7QM2FarYlbMKlbbSO8fW+c78nu3+4WlobKoUuurfNyjLVqnHadN2ldIDzDs0IuDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055092;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Cuo7ik8Dm3INmc5Eey3HB3JXslqAEmSmVqTHzfP3e0c=;
	b=1genUKi7RafjsPHUEqWqFTMFPHQ7n1kaoFAm9iZbKSsf6FMPWTAeONwIyguzSx5sEKy0
	 vMlSNa1SQFz55dAEojD5HFwbDRzCAbDygYMxGc5KQeWWnH3E6qz8aKZR8BBBDTHH4UFYT
	 S802CsIpuQsCbbSzceqy2tlnCCZAQycIMKGnbfsOrb/OudunKX+UOd3+4vLvfWO0r6yTK
	 lXSdFgmRGhlR9jZQnynuzGO9nPajkSZ6IzzdD0Lun5JnMPdFCfm3xfl0I3L4NJgXu010T
	 s+EqJGTPer6xQqOx+YWHE5wLPKRmoTiz4wFWDfkDbxZ6c5qgUVgRRj7xuYlpin/dJjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lists.scylladb.com;
	spf=pass smtp.mailfrom=scylladb.com;
	dkim=pass header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b=WdJFr5SQ;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3378606A33C
	for <io-uring@vger.kernel.org>; Mon, 30 Nov 2026 16:11:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3378606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lists.scylladb.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=scylladb.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b=WdJFr5SQ
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a358881793so5669474f8f.0
        for <io-uring@vger.kernel.org>; Mon, 30 Nov 2026 08:11:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lists.scylladb.com; s=google; t=1796055090; x=1796659890; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cuo7ik8Dm3INmc5Eey3HB3JXslqAEmSmVqTHzfP3e0c=;
        b=WdJFr5SQAz+YECD2ns8Lq7pR+hZTxhZRSxOcphvK2cILcsBAgbNY/A0uPC7yEc9NI3
         AahUcqM757VGVvvCmuePf48rLZ3R38wriwZaUf+DAb0of8vGdfy9pxRMilnqcT3sNI54
         n4LDPM7KXl1j5+WE5vq13VMO7vSwaD6pYgLkjmnZeHZJK8VN8/6oE4/ttfMqAAYJ7zo/
         tZtPsn3ouNde0by1HQHIgmj93oHwW4degR9JolQmWQREm3JS7xGwTb1FF2Z7m+b3gMly
         9ATVpAUJsR+eHEH+Gm2xFRt6TVWYs8GaJWFvzKvz0ci8NG5mY59G8W2KQHCvas4Sn6/2
         Lrng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796055090; x=1796659890;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Cuo7ik8Dm3INmc5Eey3HB3JXslqAEmSmVqTHzfP3e0c=;
        b=m78UTcr+U6Lcg09jWSUr/ppJi3Q8HZAEvbCUudubT86b2iqVUw2W+z8znVgxFWq+GS
         fkGsB73G/w9cS8GwO9yDZZuLz7jYSeZvpwkhDxhF+4RJCBkEVETGpNk7dqnYGhCAyTuQ
         dPSlBS2lkxh/GZoI3NCAw6Yq2uu7zLHdeasJ5GA7Zonni65rpYxD7hRb1zNVUM8Z+nOu
         2CIMRkHk5+9L6RpuIv18aTG4HowdleqZSm8bldqp9ycsCpQqBPKEzzjGPwxDAtDRFUh7
         GPcbFXLBk5GIkaYv2JU5JyRWbK0yMd2j2t0Y/BX8GypiZZEIiwDKNiiKwCLhjwwLX4n8
         L3Fg==
X-Forwarded-Encrypted: i=1; AL+hErE1eov25+ZOdUCkJoRpfE7KwQbOlB6XRBFWerols/AD152dKl6CM7jE+Qe2Aq2+eFgwjg1j67/ifA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9ivQoSht2w23sGia0gPUg0LTgAykJgxV4NFovAtPydvFD2Q13u
	s77vPfcZEPmfTYlCl55m3eB1A7ml3w33d8yJxn9TndKeJJwZjdZLugMPQpSmhs76m25TJVoshta
	mqi4O
X-Gm-Gg: AZFdTZd/7VUuOuGGD1Srps8DVFndYHxZQ2pWdyiMijdyEqsqntUtbbYFlJjhETLGksq
	B5b38LfWr/cdrm7haizrHLNb6Z1FfQlz3umxiPn3bHYqmZpuTgnXknMb0k4Sk2Bo224dX+5nEjP
	hJzf8PHFxbPf5n1ZqQouijMdF9QKnx1EvHd2fo3+DSXQ6RJOhksjzl0gAQ/0MgxBbPALDoiO2vB
	lpz+8B+ZoxzbKD5kasiIqxLWY7woqdnQYse4lRK5nzltDFrbnLh9NofJ2d0bgtFYk7jkCDR4KHn
	Q/U0x0qyEEVpo9N1Jv1My2Zacz2tC7CJe2hB6OW5xXCobGtdbWUnawyY4hd7whHVPmM3bUZAW2c
	YVgJ3Fuj/vfmMPmyDSohKM2ZwwPFvx0y39GQQ3jB481cWPPvtZFiCdkNSb7CdNo2ehs0RxsL2mY
	Gs7bGfDyG7CIAlvm1s0VW3dx5bI7gLZnmLYUwpCAXxy0npa4g/4CLUdUKuxQf1e27VTFnAZd9Yk
	jV+gZMBB/gXxqW+TQQnsqIlsxWkZSA0yUhSTLZGpFAjFeIx7ei7DCDOB76d9oFC91Jl1pv32NDO
	xpmx1TfAttWw8egUwYK8/8jZbZSqxNZvPnsbHgj3hG+5KU2Lw1kGjSBHB1s=
X-Received: by 2002:a05:6000:481c:b0:4a6:d298:832e with SMTP id ffacd0b85a97d-4abb6d04fbdmr62539826f8f.45.1796055090257;
        Mon, 30 Nov 2026 08:11:30 -0800 (PST)
Received: from avi.scylladb.com ([2a09:bac6:3ac2:1137::1b7:18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4abbd84e661sm61188151f8f.18.2026.11.30.08.11.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:11:29 -0800 (PST)
From: Avi Kivity <avi@lists.scylladb.com>
To: linux-nfs@vger.kernel.org,
	io-uring@vger.kernel.org
Cc: Avi Kivity <avi@scylladb.com>
Subject: [PATCH v1 5/5] nfs: set FOP_DIO_PARALLEL_WRITE
Date: Mon, 30 Nov 2026 18:09:46 +0200
Message-ID: <20261130161103.1972677-6-avi@lists.scylladb.com>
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


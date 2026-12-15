Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797305239;
	b=SImEiYAav3jx11cQmUk5zX7hq3jLo8SbZHEx4qxVDGdI9d03EA0CJuCnKd3okoh/4NHr
	 KAK+G27f+Z9QtdfBxrOy2nN7WWg83Y1nkOnFNFVdGQHfTglafDZUgM1pfrUrcPOrYrmpL
	 +V1B4S1KyM06gTPcQ7OEKTM6Je5TqOUBCYEHW1sOLh6pgVmNyy+s8SzNb1PDpgWZmo9qu
	 99uUF4LZSfcd+G/0644FRV9SHN7b3J+XDe7xiBVIrim3dMwbWqhIPhaZEojk2KGFR5h+I
	 cZEci09UFT5aTeOYiREp5Ks6h1eXSoV5w4smqchA2yGgOEzccHKqJY1KbknFy35reuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797305239;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=w2gdRwyICoNQoUW42Lo5VPTxs6QCznqpDKLOJE3WmWM=;
	b=fRGEZvVvs2Fa2qShDlTzO99dQL82CAlvLNyI9rA6MkByKVjvvr/zaw4m8Sn7VHcqKzd+
	 KJa71sZlq8UlJ+Hhn1NhT4OSyxu94xc+Eteda2kiD6MlomO4kNgxRBuRj37Rdy209WhwJ
	 y2Lvebbe9d2qN0Dz6R5/hPV0ZyS92gaPJxV+c1NrSkFcl3y8YHBoYFHkxgaD5fnJI81vi
	 JILS+dmqZYZtaCAmYlnedkc75PX2oBztuIet2czqqqDXetb251W1vyO8aNQLYKuHUe/5a
	 m5Lej1dsfADSh1lfdjoAItKCfZC7lQV0On+6IlfX0TVQdyl3Ya6JgMGNW4KpWEDiYXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=mZdGkBlX;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DD35606A31D
	for <io-uring@vger.kernel.org>; Tue, 15 Dec 2026 03:27:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DD35606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=mZdGkBlX
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f0213202fdso1766465ad.3
        for <io-uring@vger.kernel.org>; Mon, 14 Dec 2026 19:27:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797305238; x=1797910038; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=w2gdRwyICoNQoUW42Lo5VPTxs6QCznqpDKLOJE3WmWM=;
        b=mZdGkBlX5koFfMc2i2y/BLGmrG0C6TE2DwLtRsopuZ4bJqoRKLo+8JBBpY4TuVdgbW
         e0CeTt40W9ER2Tavno7Anwkewlaq2TWlrQODS8IrGrwI6AMnW5bZPCfjsXdD0gWpb8no
         UbWHIcje16EvNmn5r1M+O89OICI69ULaQdM3Hb8NEymLERCGwKxWtM0yeai1IR43M+Dq
         b4XHv6tfX151NXvFgcknSbCbtKTcuNgkBNJdrh/ZgkKa+kLzRpxpo/QZsmPegl1qpeCo
         J/Cl8DC/ofyjnxABMH0AK4b3kwZIDjTlVRtiQezJo4de8v9G68HL3Spj+z005iB/Gmew
         ILHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797305238; x=1797910038;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=w2gdRwyICoNQoUW42Lo5VPTxs6QCznqpDKLOJE3WmWM=;
        b=nB4B1Kn8CSeJaHcTs3LEV6u/Ao7417gMx7EtVfQXejeHyNT3Vm2Bm83jYYcO1VnZcJ
         wDcXJgW9Mg1FEfR5NvWpGeuxOwtcv+7fL0+mqtEeKKSnBe3tLJ5nYi4BG2LCIRN9XzIA
         EsJicNRTbA7WQrX12bIM2mFZerHBwyMhp7nGRmv/DTEXRsoWdc5Nlz1bbwIoKBiQXy0q
         lgDrtIRSSehbD1Pdp4o1J0usIBx1sbubicEDstASKPaOBlbzImaNMea6B4y8LZ6wGgf5
         WSbpQ6NHxJb21PTkiNGucOITT4v+VrPJ2sr9pDf25ulAHFUNnEykb7edyR1OcK7joMQJ
         xlNA==
X-Gm-Message-State: AB4q+uFU73Mt1ennX2c2FnHkS6Dq7DWJshF9wLecbRtpiUi8CikhXS5B
	ILh6w2ukRtJVygHCII85YZXXbn85Ot4Lp7R+fvsC2Lxjoehpn5+RC12TWJiZMg+59LddxhYRmqo
	4/kcRXeA=
X-Gm-Gg: AZFdTZdD+myUDltmUqCGtWyqjx4HcIkUh34BRYbr8dYA6+mfsa75RPqHYd9wQIEhnLq
	/TlaLU18Rv2iDbiKEt7quX2qpodcrVOJUAHUJiPX1bsuMoor09u4tVj84/uw59UvWxFxS3aAhmJ
	tBxZEngcjHHGtafEYb5L2LPIDpmXQI8w4CdTerYQStCBkXy1OypTg2SLsR5c4OyZA5IK2GPXMv+
	ashmjRjmLyrk210vp5DSUecjLtCKx5MAXMOq5S6hh8supEcHdV63BP5Soq1uKTCicMRR2/Y+3Sq
	lOPmXjPaV3AKGBectM/+BnkKFAnqlX5gTH5HQgVKZA4jas43TPA3zi7JATduZfguDY2UJT+ptx4
	uQlL65aGLrWriwFFUfAH3AWFiPrbPaauATn4B2jCiCN4ENihVRVtg4sDhNW3+FWHre/KYS+AGlq
	oxu+tsBYeufN0HcnilBN+6SmnI55pdTWPhvZEQMaO1nA4+uFqv8JU6uwzXTAuQ5TaCmW3BTtL1M
	95qicyjGqySpmXw1exubtLweS2bERMHCtZBg3WncB3B1hE3W5as8rmmGhj6mUqwYqmF52/HE7fv
	InndQ9t+FYo0X1WZuRGof6diEtEdFFIQM3UuNY1GKNhNPT/s24iXyh+wFJCyDlBhNbnHDx+qp9f
	VyPJ9CwJ68e9iKNiL5pQYpVFn7xQsVWCoNHc=
X-Received: by 2002:a17:903:28c:b0:2f1:98bb:3c79 with SMTP id d9443c01a7336-2f5047c53c2mr7724885ad.38.1797305237659;
        Mon, 14 Dec 2026 19:27:17 -0800 (PST)
Received: from m5pro ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9cad1sm3497675ad.48.2026.12.14.19.27.17
        for <io-uring@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 19:27:17 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: io-uring@vger.kernel.org
Subject: [PATCH 0/3] io_uring/waitid: pid hashing and multishot support
Date: Mon, 14 Dec 2026 20:25:55 -0700
Message-ID: <20261215032705.1249856-1-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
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

Hi,

waitid requests scale badly with many children, and there's no way to
report about more than one child per request. This series fixes both.

Patch 1 has requests that wait for a specific pid share a single entry
on the ->wait_chldexit waitqueue, hashed on the pid. Today every
pending request has its own entry, so each child that changes state
runs one callback per pending request, with the waitqueue lock held
and interrupts disabled. With 16,000 children and a request by pid
for each, a job server goes from 1,900 to 27,000 jobs/sec, and 32 such
servers in one process go from no progress to 64,000 jobs/sec.

Patch 2 is a prep patch, passing the siginfo destination explicitly.

Patch 3 adds IORING_WAITID_MULTISHOT. The request stays armed and posts
a CQE for each child, with IORING_CQE_F_MORE set while armed, and
terminates on error, including -ECHILD when no children are left. The
child state goes either in the second half of a 32b CQE as a struct
io_uring_waitid_info (IORING_WAITID_CQE32, which works for single shot
as well), or as a siginfo_t in a provided buffer. Multishot notes which
child it was woken for and reaps that one by pid, so it only has to
look at all children when first armed or when it falls behind.

The series is against for-7.5/io_uring.

Jens Axboe (3):
  io_uring/waitid: hash requests that wait for a specific pid
  io_uring/waitid: pass destination pointer to io_waitid_copy_si()
  io_uring/waitid: add multishot support

 include/linux/io_uring_types.h |   1 +
 include/uapi/linux/io_uring.h  |  29 ++
 io_uring/io_uring.c            |   1 +
 io_uring/opdef.c               |   2 +
 io_uring/waitid.c              | 763 +++++++++++++++++++++++++++++++--
 io_uring/waitid.h              |   1 +
 6 files changed, 752 insertions(+), 45 deletions(-)


base-commit: da07a5ead34ccfbe3f0f2364f44c1067d328124e
-- 
2.55.0


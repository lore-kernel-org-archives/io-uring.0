Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796055086;
	b=pi52isfeCv9Nhnvaj45i/svFiGTBGtrYXsKUdRNRVDlom9oVYRm+2G2vM1WLKoxqEGYd
	 WIyTuUEd9MZo6CgvqzQw0XiHWCsyMq/rq9AT0lvtovXsSyTnKG0HOYOzxCkfyyFYS0zV3
	 lBIR55xNvhB3761+PxOU3/JEXkKMIhdc48Xqcp1KCqzBSvUWEQE4z7c0Kb+YFPCC4UR4r
	 NYue/23b1wlyUdsZeFey6v+APIdvvAmYcb89KwMZCR9mKACEpVdL8lo+U25FyY4EbP2sD
	 Kl2qV9eyvFxRmboSnQNXme/qGCtOESNLf2REdJ6tT/om7sozWR/ehoM5GazYhQE5NaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055086;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XfABFStIbze1U5HjFcgX3jWJc/2B4w4nQrjPPbToKpU=;
	b=GLM4xGHfpSR0Wd4hyMZXfiw0qXqqYrRIOgmdwXXrQS+eLa6LIlrDPu0R560TnmMZYxNB
	 9NQEq1180oWmssOl033wh6tbRELuwtq9P6lY47j84MpKM7sQnvjzAVtrGb22Jn5WjO5ic
	 reT+o9kFvFA52j88+2bMO48ItQaGD2TqtG9m9sSLXkRhTyygS4X9pb4Ld173NUfXE26er
	 XTWrcp4AAr34RiavCLolQA1vmek8E1/v06e0FYxCqetSgG7YGlWXX+MJcKD03rIxGYFZ8
	 Jj/xXiA9bhwikP2q1bnArUNI3gHS+jbCSDVtvPEwfYitd0DB6H4cIpUZYXomeDGudnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lists.scylladb.com;
	spf=pass smtp.mailfrom=scylladb.com;
	dkim=pass header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b=hH+O7AUw;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99C6B606A332
	for <io-uring@vger.kernel.org>; Mon, 30 Nov 2026 16:11:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99C6B606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lists.scylladb.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=scylladb.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b=hH+O7AUw
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so91155385e9.0
        for <io-uring@vger.kernel.org>; Mon, 30 Nov 2026 08:11:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lists.scylladb.com; s=google; t=1796055084; x=1796659884; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XfABFStIbze1U5HjFcgX3jWJc/2B4w4nQrjPPbToKpU=;
        b=hH+O7AUwKxkl+SaEwDYaphjYNMGo4F0B2esr7D1AL0bI5MRVVUVOdxzEyCXEL0+yx1
         MFucfJT/Q/lC+WGIkBP5TaKK0yd3dzGmX8HtyOXCWbE5cNmOV2OHlLDCQLRGOMycqFCB
         7HOCSUu+hO2U7RCsPjQvxCDwVwi4GDK+p7VUqdHakEQcREXqu432SkKExMCY4zsXBEJr
         w098SOyc9Td566KmPtRj/08T4YQx49PqAje+M0cDiN1v15+M/IzKGC+x/T9OEaxnK2B7
         dQjohirVV8GOdP/z2soHRB04kzbQ+E7lP1g9OOv+EwDZZfsGdbmIGJ/ATIvca0ec/CHF
         ARRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796055084; x=1796659884;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XfABFStIbze1U5HjFcgX3jWJc/2B4w4nQrjPPbToKpU=;
        b=tBdATUyZLKu2LQiK/1agsJ3Eo6fj6Iwi1Tg3EhhUiNsB3ZrfEOnNHoxSB8xvFNuZzS
         ugKfFEdDnOnivAjYN5xlFGIJIKKSVjSaVw9HN9k9FAjYRwpetWmQg376As6if6u3FsaY
         c3UTD5GwTRLh89+lHPj/67P/nAaj8CzMnocJ8a2haEI9WkQkA/F+CBgB2QLdlhDegQVH
         WN+qcmnrd1yeeKnsaJ9QOkJO2JBDM1R5pAyRqjvTMQVt3CiL6MnC3o8lXzS91PAQZD5R
         tdiNK/zGDxjdgcdoc7xwd6m2nrmmfjIAE7G/W2vhvPQ3Mr5YR2i+GyDFyhogvQsgWXrX
         4t+g==
X-Forwarded-Encrypted: i=1; AL+hErFK9NIQ1aYuAhM4JCOQlsXi5MJI/ystwLiwgw/DQw2eK+2C2Z+Oq6/myRKlcqdjuozGt9d191S0ig==@vger.kernel.org
X-Gm-Message-State: APuU4Z+U9wUw5oKtfSAgrHdPCSPI2jZlxbmXgWQRqNR6H+p07jv8sBhX
	WcnwoUWuQkEs+vasaizI8OQcmSQsml0K60SbpljfT2+ZOfybONO2FfaVJFA50hTXy+KPdRR0Iv/
	iq6o8
X-Gm-Gg: AZFdTZfxcPjQkqk0Xgj2/x1SCdKwl30OQnOYJ7bF3RLtPpNUx7WD1UGBgItBUBtYPgv
	F2Ux7RMiszz8CopFrHGqP56NRa99xnnFn2TXvv+GZ3KwjkRteQ7AYFSCYWToEyfohZ53k5C8Yj8
	kfPteITAzmMQweTJVC4CL2QkptwZ//NjvtX54bNeXhEMml00bsnQrQoxiZRWM2kiVy84K0VgWUl
	MEGdk8bFtK8LaqA6rsKUtnj6NCdK8zQFqgNhjkQgQfJWU4UfpjTWiOQnUNk0R1ahn4nDR4ibNli
	RKkQ170wjV6wCkgBHuxSJiQ6BOuCGGvENlJkNuxq6v0+q/XutDRJ/o3lClBd51kKKsEVZw58wy7
	kvzax7x08pP4UzxFx29uQAlb0cyaYwCPpocvRa7lPiopqKEfKPRTs1v5TrlTnSqFdHVTBbViija
	jqz2fRLzl9UlzrF7kVlGRRXz6CFdgV5u12PYgnjgPLNDX7PIGHf0YV6Rjif3kBCjNv9rqQ8Yf4I
	L040/kSgLWcBAkx/RKWwOZU37jxPgmvYEtmzTWb9IPj646BipaBfYKckInQpLwqIg1F8EDh6U53
	0SCsH6Y0JrWe3Fn4nKpjwYvA/lpZlWV9ra2GNmMMs/PqoFg7CQegmQyXfA==
X-Received: by 2002:a05:600d:9:b0:4bb:aa4f:c025 with SMTP id 5b1f17b1804b1-4bbaa4fc0f1mr280963375e9.1.1796055083729;
        Mon, 30 Nov 2026 08:11:23 -0800 (PST)
Received: from avi.scylladb.com ([2a09:bac6:3ac2:1137::1b7:18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4abbd84e661sm61188151f8f.18.2026.11.30.08.11.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:11:23 -0800 (PST)
From: Avi Kivity <avi@lists.scylladb.com>
To: linux-nfs@vger.kernel.org,
	io-uring@vger.kernel.org
Cc: Avi Kivity <avi@scylladb.com>
Subject: [PATCH v1 0/5] NFS: O_DIRECT aio and io_uring support
Date: Mon, 30 Nov 2026 18:09:41 +0200
Message-ID: <20261130161103.1972677-1-avi@lists.scylladb.com>
X-Mailer: git-send-email 2.56.1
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

This series completes NFS client support for O_DIRECT writes.

Support was mostly there, but NFS did not communicate well with
aio and io_uring (IOCB_NOWAIT/FMODE_NOWAIT/FOP_DIO_PARALLEL_WRITE)
and scheduled work even when there was nothing to do. In addition,
the series prefers io_uring task_work to the knfsiod as this avoids
context switches.

Before the series, io_uring punted every write to its workqueues
(due to lack of NOWAIT support). Linux-aio initiated writes directly,
but all of them completed in knfsiod.

One thing is that task_work can now take the inode commit_mutex. It seems
benign to me.

Performance is up 16-64% against loopback knfsd on tmpfs. Detailed
results (written by AI) are available [1], both fio and my target
application, ScyllaDB.

DisclAImer: Claude wrote the patches, I reviewed them to the best of
       my ability. I have kernel experience but not in NFS.

[1] https://gist.github.com/avikivity/110cfc22f2c5381e473423437e9ca210

Avi Kivity (5):
  nfs: complete direct writes inline when nothing is left to do
  nfs: run the direct write completion tail from task_work
  nfs: honour IOCB_NOWAIT in nfs_file_direct_write()
  nfs: advertise FMODE_NOWAIT on writable files
  nfs: set FOP_DIO_PARALLEL_WRITE

 fs/nfs/dir.c      |   4 ++
 fs/nfs/direct.c   | 118 ++++++++++++++++++++++++++++++++++++++++++++--
 fs/nfs/file.c     |  26 ++++++----
 fs/nfs/internal.h |   2 +
 fs/nfs/nfs4file.c |   5 +-
 fs/nfs/pnfs.h     |  19 ++++++++
 6 files changed, 160 insertions(+), 14 deletions(-)

-- 
2.56.1


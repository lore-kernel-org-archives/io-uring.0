Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796124118;
	b=hr2QAohAgY6eVxJktTraF3w/7/rjYKTXPTWY11RyZVrI5AaHs3ub27FcOlgJ+2NHxSHH
	 wvXzGfxDhWo3Htx5wnZfS4ee0P7w0qodj5G+0fJ9Dsw5UhhEelifC8dTBfLb+rHWNkU5v
	 U+sV+RtX4jzbHapHqwEpWZA8zjo0AWJVAe0w7YaMO8Nu+tPYsFVToXbe8S7qZX4t/rSYK
	 LUcN8PBNnRbDPgxPymEDTud7uG3N304gdJ5sOlcBMYtXDXwFZ/SxjGhFdlPSZJRIiQymI
	 jHhk8geYZIeWzYwIt/V8XjlYp8UgtQwHCoA+LhMT8AfyLC0ItUpWaKLwz6hQIhPAAog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124118;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7UvPaGUs2j6iIPf3xVABIxOFAAgNAuaLTBb+J+FQykI=;
	b=RcF4M1zIxDAr9w0/jpMNLWyIPmW4W2Z+0Q4C3hy2Mg0Xu0ACJYwc690FtHmtdLNnmjL5
	 7UEHqWi2QueSxbS45bC5s9qJjuE2+bGoVbhptBgzD+NqEHbECxK0/Hza7G8yLotiYssMC
	 kaLWFGeBTF26QWL0c5ZmVKNfeDneg0RWvy0ADAvHccU+KQniaw/5ZB4pEel5J51JrqY/A
	 Vhha0dB//2afF1bdGecbZ3LNoQCpudbsVanFq3AXl6+FQq8rf5tfZRtKMFzqvXQNRu1R0
	 CjsjhERRij5ATzTiZTPp60PCWdo09hvy9sxC8I6j9Yho1KoQHW+0RUxD5JMRtOjMj/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lists.scylladb.com;
	spf=pass smtp.mailfrom=scylladb.com;
	dkim=pass header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b=PErx3Gjy;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F24AF606A32E
	for <io-uring@vger.kernel.org>; Tue,  1 Dec 2026 11:21:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F24AF606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lists.scylladb.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=scylladb.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b=PErx3Gjy
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so8983878f8f.0
        for <io-uring@vger.kernel.org>; Tue, 01 Dec 2026 03:21:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lists.scylladb.com; s=google; t=1796124116; x=1796728916; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7UvPaGUs2j6iIPf3xVABIxOFAAgNAuaLTBb+J+FQykI=;
        b=PErx3GjyMO1ZqWxeNjxBBGcdxwe85S08OPjESCmBkIulNTHVtnTGYEWQDuhbF1+P+a
         ggVLma8BETiUYW/Qr8FGGtRHA2lwoIL4boGSEYxIOKJ+uv6jIJH9wHjSB+CUQq88OMwM
         TJl0XPwXdIdG+X+4PYSNFfyDNrc6WxA75xoduzsJFEv+mXHdsBtq6kSQj6HLc1xWvKzw
         BEfcwlv19wPRBFikKzP/bFFcYSEMPcUkfgPIvghxVUu9G0GfH75WQIUJ5iBM68IOGoKH
         EZMJw6ndMRaVR8ZoaoaLQ/eS+0xoQdhffoY7gkDuLloi/JpLWTLWjfOTbCW5NOx+vgIy
         1PoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796124116; x=1796728916;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7UvPaGUs2j6iIPf3xVABIxOFAAgNAuaLTBb+J+FQykI=;
        b=dWxSnDNgxfCTKDQTgvHGvZBNnsRX3RSfG6JIHrF6GRjUwlXrtKn1wEvDLIDbLQHEF8
         lmkeiyqH2cqi2SKMMuJ+19pZefHH95vUmcJRoFw/P/WyDxlHnfSwyjoxiZucMzoOUWxP
         w5w0MH0AZ1NwnUsDjHjowpxguimyHytxv+5QBgJcir44yarxYqD+XCioDJpxUtEjkmJA
         Bw7MO2ZpYoz2QUaJxLQ1A54Piaw138sr7/GLsM2sC3X2XT0EtK1aU+hT5cD6s/KpafPd
         s7db9bptuLY6btf8RbNsWM7qVrxvgc/cR2h5tm9wdOv8pWngU8g6+qRV3YuA3griDq18
         Myqw==
X-Forwarded-Encrypted: i=1; AL+hErHFxOWn/YZgiYcjZBtafQn1VH+DCvvkjPwklt7YaWPtxl6GZCJRXO4yfcveYORXyEYKKZOYFpNbUQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+l8JMloQoxyJLjYh4sIOtFpFb+exWFnuYsLLy5p5txOk/xcA0N
	hsQvlbm8+XVUOoz+bIdCzmG9A48bIOiq5AD6urpGBdIagk6uLRHgFT+WiNz8fkHoj43sNmAh85I
	m9nA9
X-Gm-Gg: AZFdTZfJrPSJnoWl21tVaxzkIppPse71eq4AseYlu05xcrGbNoRbYtFvG41DAMzvWhf
	zayOsP5KZ6MPLBD1M86FgzHYcbh+Z2K+wrf/nIHo4EbKN/YQf8Uxqdkyc0HA/fZUny4WiODqveY
	lHTi1YhGQKYwFqJXSKoU2dTL3ctPSoIfwjgDtk8HQZmCkcateiQonTmFTsGcu/oKQ9NRN5GBTvl
	W5poSaev5w5FL6OnO+6jWgHCKBCWrxDglhqjMUnnsENohsTN/wgeshb/nzRuWWL/APnXeFcTSNV
	Ds4Lxl2Z/CmSZOiEMun1JN9xr4cR5QSAXrfQSAah27IjTn4igm7R/xsNM5bmRO59YwuDjIBH2C2
	B5tg9EO/pCHmri53O1lH2or9owGhIQIqQnrINP1VKb+pXN5697Youa/OaoRy/Z7S2TBmQdjpGyM
	KB2lKT/j8wRMcM83jmPIPNEsOhywCvM6D1OsS8peLxIZ3RkdiH+3GxO3z47OHfqs2mm9OMI75Uz
	VN+cdb5aiL6PCzBEfIH6pBgZ1owWv3nYXj0qa7zs4eV2zRn8p642ZTEo2OdW0mdlIl6jLLd8pVq
	2PPUULdqeY/khAdvk50d4fxsY0rfJMSWzBCKAHLEaoSeZF1M4lKkoSc9asuVfiU0jO5lRPH44yl
	gF5k=
X-Received: by 2002:a05:6000:22c8:b0:4a6:bc53:2466 with SMTP id ffacd0b85a97d-4abb0d52547mr73009873f8f.16.1796124116410;
        Tue, 01 Dec 2026 03:21:56 -0800 (PST)
Received: from avi.scylladb.com ([2a09:bac6:3ac2:1137::1b7:18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b110c3csm67625054f8f.36.2026.12.01.03.21.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:21:55 -0800 (PST)
From: Avi Kivity <avi@lists.scylladb.com>
To: linux-nfs@vger.kernel.org,
	io-uring@vger.kernel.org
Cc: Avi Kivity <avi@scylladb.com>
Subject: [PATCH v2 0/6] NFS: O_DIRECT aio and io_uring support
Date: Tue,  1 Dec 2026 12:37:13 +0200
Message-ID: <20261201103843.2855815-1-avi@lists.scylladb.com>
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

v2:
 - new patch exporting task_work_add() for modular builds

Avi Kivity (6):
  nfs: complete direct writes inline when nothing is left to do
  task_work: export task_work_add() to the NFS client
  nfs: run the direct write completion tail from task_work
  nfs: honour IOCB_NOWAIT in nfs_file_direct_write()
  nfs: advertise FMODE_NOWAIT on writable files
  nfs: set FOP_DIO_PARALLEL_WRITE

 fs/nfs/dir.c       |   4 ++
 fs/nfs/direct.c    | 118 +++++++++++++++++++++++++++++++++++++++++++--
 fs/nfs/file.c      |  26 ++++++----
 fs/nfs/internal.h  |   2 +
 fs/nfs/nfs4file.c  |   5 +-
 fs/nfs/pnfs.h      |  19 ++++++++
 kernel/task_work.c |   2 +
 7 files changed, 162 insertions(+), 14 deletions(-)

-- 
2.56.1


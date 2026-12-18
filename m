Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613088;
	b=WhXwy2JcW9BPKmVKr4Yx2zXIqTnbXkDgZZJ0QK+7Odip1tvsYh227mfBGQuaiVny132I
	 VHDTsqNNWcrgbW4RrYSrAO2uNDokGPOQ/QHOnPox3UuQtkODdmJAJcIbEol5+GjRzEikt
	 ew210Lv3MlxChOKIAk9fREpKUr+ZVrizrzDHchiaKC2ZUpAgQZckNssZw5HIpcidSuTZo
	 dPQFV5XUrJrWUFNDh6RZR6zulgTpdrOeDwVomGwZYrlr1p9a86+FpQmo0+ktfgTKi1+tw
	 i7dNNrE6dANDpY126osaost/225waSd7mox25QjW6lxg1+WzDQc5pQeyfRWFUdsip6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613088;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Ly1d3oxBGxjfIpOhOlge1hSMa4ubW5C4ajYSrLpzJj8=;
	b=PRZ+hfXIILIYing4MJU6PTwAPIytPmsb7H7F2Tli5O0DaCOxb/lAe9fr8vajpzSqZOxs
	 zN9O6KYmrJ6IDMOri5BPBiZIjNjkn+KriwQcrjWP8qsDzFx2bU6wBHvus/WxLFgThY8+G
	 Ga1dzBTZ5FlevdhfsvJbEV40MamEY5UnaSVW0VWUvrl+4//QygjumQwPIWItUqXyxSAsr
	 D5ZJ2WwjWxnSsNezfpNm4tz6Pb4ZNCneG+BLGmiUhrH8UBhnw5mgPypEi8bXqOpnby2fP
	 eKUVVSz9KGNZsUZ1ZNERIMv03gjUbI026TDdttbYFTa9pAfF0HmWaeWE4tyOe8CU3iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=mUPmm4Lc;
	arc=none smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BF52606A32D
	for <io-uring@vger.kernel.org>; Fri, 18 Dec 2026 16:58:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BF52606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=mUPmm4Lc
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-6df5e315bd1so2059715eaf.2
        for <io-uring@vger.kernel.org>; Fri, 18 Dec 2026 08:58:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797613086; x=1798217886; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ly1d3oxBGxjfIpOhOlge1hSMa4ubW5C4ajYSrLpzJj8=;
        b=mUPmm4LcaaKqapZ368VxVg4ZmXg8CnPsdCk1D68V8Plw3McwoOr7BZF0SH/pCOrAYN
         mFEU5NLvwNI0Gc2wknfaeJGlzypbKK4jpu+AWXug8gk9N0kHAjjgkDX76SWTdpeKOh7K
         im+PxudXF+oSY0emAMlVpFx5ujqaqv8P+RFzhs2J2eRKoO0g+p7Z5xDgP4DR/gPlbbPj
         FPYHNsI7UPnBOvUqqYTxPfSem8JBELPN04KjPHF2PfEEB2fPIL2LbqAI4j2j2JQMbdqq
         S8nxq4DU2L3p3I2WFSRS3uT+LBKHq1OYq/z6A3YsZ0bPlz53mXFuynGxPMhQG8olcwHl
         7DAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797613086; x=1798217886;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ly1d3oxBGxjfIpOhOlge1hSMa4ubW5C4ajYSrLpzJj8=;
        b=LvtFgNdEbY4tSk83MQ/y/caBSM61WsKV8UCpkQAfAb1n/QaSr1AsgbJ+l9ZdAnj+OS
         EN8x0CUrwoNTfgr6QMbZS1k1ejny0AEkLHA/B6W95gDSRFJUpj/I5Ju7njClTKJKf1Bj
         OxKeQkTcZg5OBAjMlUJEpVRfzvWfNm1UXQoHN0JUBpiZS71PvjysOqdeSF90Ji/JhTJB
         SE/0MvHDNHckaso5lGNWXjht6vtxq1qWhwB/iqkUvLV1TLk9on/F2qd+4lzAGSfnwVsz
         8n7VQgZ0priofEMDTEgn09fIPxZ87P3CtepyrtnM0jVNq1c+SKxwz3PMYbJt46XnmL6J
         MGQQ==
X-Gm-Message-State: AB4q+uFcnBKVo8q5WBF1ajIYlHKquhTwB3PgCHmdeGOqXssXjc4QNBCA
	sMnAA3XB7GuC56JbyD4yTVyUV+jmswHeSDFA+djQKb+13lLHedBTpdcKxyxDBTDS0a1CI7CsBHz
	8oakYDFQ=
X-Gm-Gg: AZFdTZcSpBc3VNLgucd0pR3pAXaG6W7gGYj2Cgoa2iEdVkhsJ47VkAk6D7FaAprUIIj
	UhgPZzMfWHpNggNszmeoC/VrUC94ROXxGQ7Tm6qs/ySVdDhYBZTD/93kHwh0XVXk+jPnYNG4bMQ
	8Qfk6RBSLTbteJhmIO3vvMpNzwMu8cYlWeFGqqr6cIW77m/Gh/lJhBFhn1LgkfmdDATBYhe0FPt
	sZbgjK3d3mPucYl2VaE62dDbU0k5MoZe65X1f4epxFyIzdg/rFtZu2ZawSjN8Chd4Bou7JsrqCx
	98Oub0eVVPsWf61lPwT1ipJgGmt86YZw4g9WQ/puxYBkNLBpf5sg5J8yUQQ3puIUrl2g9eIS7hr
	DX/gOE2kUbVz6Gs5dNhBOMzzZG574+x3rMiRswfO+s6isFAHc4blbodBJIX+5muR1FDGIKIUR5p
	YexHPxF1gnwgBYIbxBUIRIEsiRUWG5fN5yzC7sezKz5C1Yf3DsRPtG3B4IklS4PAf5ocr30re9i
	9t39us+JlRDHcMwMPIMHgHTPU8O6xG+HnDwfnoMYCDLoZK3mGaqb96H1HglLY/BMmj8+XthexiH
	jL7s+fWgsKYGOHlv2slPu1moIM+EysH2m0CsST6L5giOd2W6OMSkVWqDtSnr9khsjV2JV6ltYGk
	4EBNw+x0enDVDIE/BhizGMHQCgqB3d8phMN1G8XYV7twx1h+ioDNjBAmHQA==
X-Received: by 2002:a05:6820:4de7:b0:71b:7a02:9597 with SMTP id 006d021491bc7-72a2b31e07amr1692858eaf.50.1797613086357;
        Fri, 18 Dec 2026 08:58:06 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71dfa146602sm11042072eaf.1.2026.12.18.08.58.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:58:05 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 0/4] io_uring fixes for 7.3-stable
Date: Fri, 18 Dec 2026 16:58:00 +0000
Message-ID: <20261218165804.1625064-1-axboe@kernel.dk>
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

Hi Greg,

Here are 4 io_uring fixes for 7.3-stable. They went to Linus in
for-7.4/io_uring-20261021, merge commit fa899d500a0e ("Merge tag
'for-7.4/io_uring-20261021' of
git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux"), and are in
v7.4-rc1. They have Fixes: tags but no stable tag, which is why they
are missing from 7.3.y.

The series applies on top of v7.3.9 plus queue-7.3 at stable-queue
commit 5a342d11117a. It also applies to v7.3.9 alone.

No patch needed changes, all four are the upstream commits as they are.

The patches are independent of each other.

Testing: the liburing test suite (liburing-2.16-rc1-32-g7e11ed11) was
run in KVM guests with PROVE_LOCKING on two kernels: v7.3.9, and v7.3.9
plus the io_uring patches in queue-7.3, these, and one more io_uring
fix that is not in mainline yet. Both kernels time out in napi-test and
fail buf-ring, cbpf_filter, futex, read-mshot, read-mshot-fuse,
recv-msgall-seqpacket, recv-mshot-fair, recv-mshot-limit, ringbuf-read,
send-zerocopy, timestamp, vec-regbuf and zcrx, all from the test
environment or from tests for fixes that 7.3 doesn't have yet. v7.3.9
also fails bpf-ops-link and waitid; the patched kernel passes both
(waitid is patch 3). The patched kernel failed iowait once in the suite
run; that test is flaky here, and in 100 runs each it failed 55 times
on v7.3.9 and twice on the patched kernel. No WARNING, BUG, lockdep or
KASAN report in dmesg on either kernel. io_uring/ builds without
warnings on v7.3.9 plus queue-7.3 plus this series.

CVE assessment, by the io_uring maintainer:

Should get a CVE:
  2/4 io_uring/rsrc: fix accounting for cloned buffers with huge
      pages

Should not get a CVE:
  1/4 io_uring: check for room before posting the dummy skip CQE
      One wasted CQ slot before a CQE overflows. Nothing is lost.
  3/4 io_uring/waitid: return -EAGAIN for a non-blocking pidfd
      Wrong result code for the caller's own request, 0 instead of
      -EAGAIN. Nothing beyond that request is affected.
  4/4 io_uring/futex: return a wait's data to the cache when it
      fails to arm
      Performance only: failed waits allocate from slab instead of
      the ring's cache. Nothing leaks.

Austin Schuh (1):
  io_uring/futex: return a wait's data to the cache when it fails to arm

Hui Peng (2):
  io_uring: check for room before posting the dummy skip CQE
  io_uring/rsrc: fix accounting for cloned buffers with huge pages

Nickolai Zeldovich (1):
  io_uring/waitid: return -EAGAIN for a non-blocking pidfd

 io_uring/futex.c    |  6 +++++-
 io_uring/io_uring.c |  3 +++
 io_uring/rsrc.c     | 42 ++++++++++++++++++++++++++++++++----------
 io_uring/waitid.c   |  4 ++++
 4 files changed, 44 insertions(+), 11 deletions(-)

-- 
2.55.0


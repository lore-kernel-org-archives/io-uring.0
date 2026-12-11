Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007861;
	b=f1Zc9aza+ROeaIMTpeMS5M5Oe/+Z7h+bhqMOFEyDcJjbiyVSMLHf363NKS4+D53fdAKd
	 PL7Gjw+8sIWrm+Kvurs4plbn+k1ZF25p6PwgfdHQ6BFIc0ngwTXJ+cteMxsTrN8aQ51nZ
	 ydY802xjceEAfD6UEPmM7SNnn8Gvo/TE8EsSmETgpuywlhFJLWjTCbhcobPAQGt7dAzrd
	 x9UN6sCVphSKbOAPIQTtv2+D0yik9TP1pxePBQriL2IriT/yL21cJ5D5loSmko/MyqZl8
	 RUCYSb8q2cq9mXRY0rUHATOGXiyNtPrg3d8bSCS9rLAGNmnDopAOpxazBcouojekSyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007861;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:From:Subject:To:Cc:Content-Language:
	 Content-Type:Content-Transfer-Encoding;
	bh=lynAHRmrmyBsa6KHEDIGsDURwwbakwP4/LjzU+V3VnI=;
	b=bjMWyNcc3hO5up97zguFZXgSfTrUkw+IUFiQmxv25RusV5ulEPa2wakm0urkIaqzFL2u
	 qM5rOVjV/1oX5fTka63ZX5ihGuqFVkZaaiPJ9amegwnjY1Nk4hxbpB+MqJlYTA/C3k3af
	 aiHjv4z+UUBuekImebv7IRB1UWKZ4wPLlzi2yMRA4jIOHApYupyK1W+N4Z/4C695Ez5Zn
	 +YehAZpdOBrgnvo+ShYE1J41SpoUz1XtgRO1xMAyBJeIn+PJLaOE+tNTogUYXAUOBlCL6
	 vZxNH4J7bCgobdb5bldHMg4g+2DIDMNf+H2nsbbYU53tzJjN6LUXIGkLTLprhvAkvsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=xeegZaQX;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 275B9606A31A
	for <io-uring@vger.kernel.org>; Fri, 11 Dec 2026 16:51:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 275B9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=xeegZaQX
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38431138772so1321770eec.1
        for <io-uring@vger.kernel.org>; Fri, 11 Dec 2026 08:50:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797007859; x=1797612659; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:content-language:cc:to
         :subject:from:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=lynAHRmrmyBsa6KHEDIGsDURwwbakwP4/LjzU+V3VnI=;
        b=xeegZaQXMSVVSKFcojjt8J05UXwCOvrpJYm1ZuG89FoGCncBQfP5HGJ95ckqgpCGOs
         ak5/qYfU0YrPJqNYCjYvK0z1/K4WSbmgIe8myR0Pp43h4R8OnZqf6vMFivZ+v1opR8Ea
         xC2bDRJldYbISBoiWkNNlB2OzJyiNivb2/ozNdA5IQAujY0Kgj/qRHR6Py9EHFg5/+cV
         5VZ8o66AgYV2KJM4B6z1uj8pX+KyLS9ru9XLJVCCvaLI+hs9qrQg8VUG9RMYCv2x54Ki
         NqB+XPoascgMjMZCVqWs8hybXECQZmYGK9wjoF/zA0e+z8uxN9fzJ7BbUVhlqFDDuiF1
         /vqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007859; x=1797612659;
        h=content-transfer-encoding:content-type:content-language:cc:to
         :subject:from:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lynAHRmrmyBsa6KHEDIGsDURwwbakwP4/LjzU+V3VnI=;
        b=MAwPxjqdN1w6rh1qXyyCPL8bCqhESlfteGDSgXV94B5f8ZfFHXTZGyrtbG5jDeKcMN
         MQD4i1CazvvQLlucq2mD5VHLbZcBnZI4vZP5Wj609o0BGh+Pwajrf0/u8Vgx6n95sXlM
         LG3WY3LXWzDNJV5S3uftVY5EV57+9OSsMdKBSkNuEubf67Jeg2PbMWULeqtupYQHpYPD
         xvDBradBxjnBPTHOxisWyWI1tnrdyv3h1IM1TL/UXSsnoV7DRM62HFINpJEspdn/mI+a
         qA49Xmwrs89JS/ZsR2DawYUXQM08PeRYRXaKAxsUs8yLzx0+g8oAP65PGzMXr7QnaX4E
         pqNg==
X-Gm-Message-State: AB4q+uHoIPWIlkO834L6DvVOhK1gtMYFwmhz6ckPIFhpEQ64D/Mcdf8I
	aqaGjQMrS/TEhcUlorsaleBO1onccXutq2VZzlH7yVboS+nphNRKJN5Ktahlw6ldttsT442msOn
	bpWJ9XR0=
X-Gm-Gg: AZFdTZdD81RX+Dv/BQ6c5KCcDv711RtCKZXy5PNOn6qbjxorPiu6Eu0SIoA1rrwWOQN
	p9XtvqWJfriGB6306m8QrJaClx3NVHVIeoG9bd/VJRvd5rbfyTMpLOfLKKjMgPCeoR30D9S432/
	Czawia59cJCsBNFyN9Pj6/CLOk72eZhONkPd3uKvqlJAs6d7eTtn+PDustgqp/IRH5ESSvhM286
	txzeJYnV/WAwuEyOKiM+o7vdWZaaObcevkwIDJ6eZHsDml3gsrJLaYLEOND57SfGKRcTJVX/aVw
	F0aExG1ogpTRD7WXL63q3+3wtRxsS5Bb0uxnq8yI0sg+eO9ATOKswgni/XUubbwAmmxGz8EvBpX
	zJgCZpZ/PbMnL2atBPtnz/ofVEA7rkLuqTVAUcGJBs66VS5Lp+0wXxW+WoTVAJ8z4vPqLAANwd8
	lwRJrE6p2XAF65rwG/5ntDPdLE4aveZJ99as5TmdMXMtznUipqYUZyUd1v0fpVBjgykCQ/eqvvt
	BmyARVUoUy0GkL6fbTjpQJHb7jjceClEeULry9W2oRB8RUPIIbcAAnhNKrvMNHfRxLQS4JvXu6b
	TpWZWPfU7EM30J96FIdSRYRuPh8U3cKltYl+Kfg2hFLEMQGD2DqnoritHgvylHbxK+nHArUmOrx
	pCriRwR4CXd+d3XK+IAK9wS9caGupdUP8p5UqjNk+9K6C5PSDrcYDelEzSqT2BpR92b+X9g==
X-Received: by 2002:a05:7300:8615:b0:387:312c:1d5f with SMTP id 5a478bee46e88-389e3624598mr3549969eec.21.1797007858978;
        Fri, 11 Dec 2026 08:50:58 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c0931esm7549754c88.6.2026.12.11.08.50.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 08:50:58 -0800 (PST)
Message-ID: <c62ba6d2-8a2d-40da-a6fa-d66a34ff3d42@kernel.dk>
Date: Fri, 11 Dec 2026 09:50:57 -0700
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Jens Axboe <axboe@kernel.dk>
Subject: [GIT PULL] io_uring fixes for 7.4-rc7
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: io-uring <io-uring@vger.kernel.org>
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Linus,

Here are the io_uring fixes for this week. This pull request contains:

- Release the dma-buf I/O context before the target file, so the file
  pins the importer module through the unmap and release callbacks.

- Only let the registering struct_ops link unregister a bpf-ops map,
  preventing a stale link from grabbing a reused ring fd.

- Report an RCU Tasks quiescent state from the SQPOLL loop, as a busy
  SQPOLL thread otherwise stalls RCU Tasks grace periods indefinitely.

- Recheck buffer exhaustion against the committed head after a bundled
  receive, fixing bounded receives ending early.

- Don't coalesce huge page folios that don't fit in a single bvec, as
  bv_offset and bv_len truncated for buffers 4G or more into a folio.

Please pull!


The following changes since commit fc66b07da5f49aed1740b2007bf69e8774e17a1b:

  io_uring: enforce task restrictions on blind MSG_RING (2026-12-05 06:59:46 -0700)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux tags/io_uring-7.4-20261210

for you to fetch changes up to b24e8943f90105a06677ab3c187ee8f93a4f2183:

  io_uring/rsrc: don't coalesce folios that don't fit in a bvec (2026-12-10 19:30:30 -0700)

----------------------------------------------------------------
io_uring-7.4-20261210

----------------------------------------------------------------
Diangang Li (1):
      io_uring/dma-buf: release the I/O context before the target file

Jens Axboe (3):
      io_uring/bpf-ops: only let the registering link unregister
      io_uring/sqpoll: report an RCU Tasks quiescent state from the SQPOLL loop
      io_uring/rsrc: don't coalesce folios that don't fit in a bvec

Tomás Senart (1):
      io_uring/net: recheck buffer exhaustion after bundled receives

 io_uring/bpf-ops.c |  9 +++++++--
 io_uring/bpf-ops.h |  4 ++++
 io_uring/dma-buf.c |  3 ++-
 io_uring/kbuf.h    | 12 ++++++++++++
 io_uring/net.c     |  2 +-
 io_uring/rsrc.c    | 10 ++++++++--
 io_uring/sqpoll.c  |  6 ++++++
 7 files changed, 40 insertions(+), 6 deletions(-)

-- 
Jens Axboe



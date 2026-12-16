Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379277;
	b=cRO4sRImUKTYsiufgXoC22KWu/trJP2GMUtIzEDidwPv6RKyr6xefhURhkjPnygNg5oc
	 zwavw9s0E3rOkP3IlEHMUUruckp+liBn6wEFaQTee1DkGIssPbEZrX/0FrAjCCNyVQwTa
	 B8xUHzNi/5aIE0hiCQbeVTTK36Jx0rwoVZ558YmtwpdJ4AwbFDh7fR0VgSsw8QoSxYHyT
	 B2RgBuKTPrNF3XzzVsuB73glqcoQeiHLXWitBEA4ykF1GN6zC6ZM5YaH2FPzLKOjT3a3Q
	 8bJmt/60OQflvqnL9CShPqDpufgsm/4q3dFiCAU+4HRv1KgarktvrNooV0Qqci6df4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379277;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=lIJAbTvsIYH+D12fyBjYen9qmH1zgnYG6zhVk8PFnb8=;
	b=S5kwjp+aJxvUkMFshTQ65MCiBpvsQk7Ynw7k3d3SQmmpLj2sTmM+ebujMlAElrc1N5IJ
	 YZoKvB/eWc3JF6VXyk5AuoCKfTa0xyOZrLsE4PyFbQTNRQIGvbyLOLGCQt5AJKBtxPt7v
	 3HtetgJbNVx69t6kIb3zO/vH6audzTlLh3niXPn429LIGNHxrvPQpQ2BPZ1oUUVSnYown
	 KOZ/GD5beDHvci4LwlD+qTIQyeObGgAcx5zV89Vhp7ud+srrEDoU/5U8+BsIRI/r9SPkY
	 5XNN1FmUBM0pqvXdgv593INDmyD9Z7hfNGE+NOV5DHGR4D5EsmxgiGWfQLYGRujYdPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GmmjLHoj;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F567606A321
	for <io-uring@vger.kernel.org>; Wed, 16 Dec 2026 00:01:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F567606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GmmjLHoj
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so1794285c88.1
        for <io-uring@vger.kernel.org>; Tue, 15 Dec 2026 16:01:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797379276; x=1797984076; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lIJAbTvsIYH+D12fyBjYen9qmH1zgnYG6zhVk8PFnb8=;
        b=GmmjLHojGZeawq70sThNAnBJuMNBDOCnkKFjQzrmfQfp8UfeNUKjuCb9uvY7RzJJZi
         uOQMTTQ1vhgBU0GyciH55TpZq2OES7blmKFFMlaCSdrUc92ARXnKkzJgxA+2Vg5Xj9AZ
         Wicqq57jvBdsDKu70WJ+9gtcTe87JRTsrYAvLZZ1lOUctujElVd1w04bcoiH3Ml4VZ5V
         Vm8h1zyp48+bOG0kdzI2rQ7nviGD5eXOSzHTWH4vVInnAt1yAAF66GLpu7w0jka6Pwiv
         DWuHPAYOKoYxLg2NuOjwlB7DAiY5j6xZhkfYxwmjuWQxSiqSQTAPydLEYFMikVo+CNIX
         bpIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379276; x=1797984076;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lIJAbTvsIYH+D12fyBjYen9qmH1zgnYG6zhVk8PFnb8=;
        b=BiOtm8A2xCjhqJg0ox5ql0o9hPprHG7E3vFf1UMEHceKGAjeZc0tqNz6WDE4CzejJ1
         QmBjKbLR579uBXZnneOSuZ/iB7fF9LqtZ7YoZkSs4s0/aXgGz4J/QyfwoK7ijRDG7r0C
         QAqXQudtOcr5bLhaGkhUQvDUJzcuUmlE+smd8Cb/DXvDYWvTAa1yEWrJ0E8Tk0WrHNfi
         Wefv7W6ZFaJKiur9/KzC+UCzftx26oVC3TmDCsVYVob5Tibjot3NV4rkFQdfkQeWIR+D
         jeqPcxjtK2uGd4KvyOM3MwQ4FvL/jZjK21rtf7FRdj07J5VBvfsDtWhGRR90xclRzXel
         YOXw==
X-Gm-Message-State: AB4q+uELsk2YEtEiPBV13cQZbbzcPIb9nyZ03kFWhw0a9Bfdghzcal5+
	J1yIUU/JRDsdCsBA/klWHc228dPe9YsUgSh9VTzpu+MJaQQUfvCnOU7u
X-Gm-Gg: AZFdTZeOtEMgu5YlrW/SEDG9pvSJsG5OZyYTM3R9bj1xtmKhFdASykc4Dlb+4hNQX/W
	tDaJ1aT0XunE57tB0YTY4yxMxJFVbI6lWrXwygdWfDC7YVcE7ezVsimJC4nQTkw6oFc0IVXOuY6
	m3JNFE3cpn20IRGQOWnSlOLuGknCjOpn5Eqh1QMB6PhYNK2c+0tTcRsWgssEgekPXr9rdxdUdPJ
	fEzUWSKy/YAIbRbtGyKkBaTh4BE+2owZPphbjL4+EoAq6fFCpRO3/Kc9zW4W6d9YRHAPkCxpdI+
	A7jCz2fwmxOF4Ifnrl7UcoUEh11j1T9J9Javjk5rsK2AtdvzsepnVuCgqHDDy0WOK4hmddHhlmp
	GxiQgXDaj1rYIWn8lDJrRoBY5oNLBQt6u38KbXYt1XqRAZhR5yIUw/LLO6ckvzTHUpjkNmCiU20
	lFMpDxpP+4aJpvrarrDDmC7e/swtUEHXwr3hrJZIM1tn0hsVeotPDx7ZDTq2fZmlaVXWqetK860
	BdDtG00I536f6u3J1rq7EYyWQ3bjkshtQ+h9UMYy7hpviimSaSDlXc0TsjoE12eCz5chukrlZDI
	YWss0Vyxjcu29WFmrcRVdZt7g+KFza4SyggHj2dLEWYhcUiLnCaJIZKtKuAvkS0dSlU47VLdu/B
	AbbhFW3Q80f/biN8FMewg0KmzJt+AhATIvlgrEHYHqxYwBSRR+rruSe8U5uLTPVl3TuJ5qcsMLl
	uqWpTVN/d38W3V7tjPq/l2dD0s+TKB04jVKr79avNcPhvFafOStCCf4o55w7O1BhnS/M1lMONAd
	fSAb8irdKdDRCXvOxoA1JMpH/gA5vzr1ovj89wFoCtiFX7IgMEoz5lbMfWz76idgFiwdyrd5UoF
	VTkrFENiht1pVfNS6SLaRrMzM+OBow==
X-Received: by 2002:a05:7023:d208:10b0:1a0:b8f5:872d with SMTP id a92af1059eb24-1b8e706b402mr418693c88.4.1797379275414;
        Tue, 15 Dec 2026 16:01:15 -0800 (PST)
Received: from localhost.localdomain (ip70-179-39-84.sd.sd.cox.net. [70.179.39.84])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78418aec6sm7103692c88.4.2026.12.15.16.01.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 16:01:14 -0800 (PST)
From: Artem Andreenko <miolini@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	Pavel Begunkov <asml.silence@gmail.com>
Cc: io-uring@vger.kernel.org,
	Artem Andreenko <miolini@gmail.com>,
	linux-api@vger.kernel.org
Subject: [RFC PATCH v2 0/2] io_uring: add CLOCK_TAI support for waits and timeouts
Date: Tue, 15 Dec 2026 16:01:13 -0800
Message-ID: <20261216000112.77497-4-miolini@gmail.com>
X-Mailer: git-send-email 2.54.0
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1781; i=miolini@gmail.com; h=from:subject; bh=ypD5XpEqwHddQPvfoX3IdwN11aBN4Plsl5b9eBOUFRw=; b=owJ4nJvAy8zAJebzwOiZnvnNTMbTakkM2YpXTii8PGf25ld5gP3tR3Us85butdojJ+RQ+ETqx 0eHeNmf58o7JrIwiHExWIopsjS2zl+rf/+zd0yJmy3MHFYmkCHSIg0MQMDCwJebmFdqpGOkZ6pt qGdopGOgY8zAxSkAU92rzsgw8ddXfQOxBpuiR63CFyb9E19+4/atw73L1xSse1585bXcZIb/yW5 h3O4XOi08VRbIpfqLmv0Suf+r0iDKa0e312wPJW1WAHuiUHg=
X-Developer-Key: i=miolini@gmail.com; a=openpgp; fpr=81859FAD2FDFF34B5C74463D4CE032E62E37D969
Content-Transfer-Encoding: 8bit

This series adds CLOCK_TAI support to io_uring for both
IORING_REGISTER_CLOCK (ring wait timers) and IORING_OP_TIMEOUT /
IORING_OP_LINK_TIMEOUT (via IORING_TIMEOUT_TAI).

5G NR gNodeB DU/CU radio-slot loops, O-RAN 7.2x fronthaul, and TSN
workloads anchor periodic activations and TX deadlines to PTP-steered
CLOCK_TAI (matching SO_TXTIME, sch_etf, and bpf_ktime_get_tai_ns()).

v2:
- Patch 1/2: Add Fixes: 2b8e976b9842 ("io_uring: user registered clockid
  for wait timeouts").
- Patch 2/2: Fall back to CLOCK_MONOTONIC for relative io_cqring_wait()
  timeouts when the ring clock is CLOCK_TAI and IORING_ENTER_ABS_TIMER
  is unset, so wall-clock steps do not stretch or prematurely expire
  relative waits (reported by Jens Axboe).

Tool-assisted content note (per Documentation/process/generated-content.rst):
An AI coding assistant (Google Antigravity / Gemini) assisted with source
analysis, drafting the patches/changelogs, and writing the standalone
arm64 QEMU test harness. Both patches were built with W=1 and runtime-tested
on arm64 QEMU with PROVE_LOCKING, DEBUG_ATOMIC_SLEEP, and a 37-second
ADJ_TAI offset.

Artem Andreenko (2):
  io_uring: snapshot clockid per wait and drop clock_offset
  io_uring: add CLOCK_TAI support for waits and timeouts

 include/linux/io_uring_types.h |  1 -
 include/uapi/linux/io_uring.h  |  5 ++++-
 io_uring/io_uring.c            |  1 -
 io_uring/io_uring.h            | 13 +++++++++----
 io_uring/napi.c                |  3 ++-
 io_uring/register.c            |  6 ++----
 io_uring/timeout.c             |  2 ++
 io_uring/wait.c                | 11 +++++++----
 8 files changed, 26 insertions(+), 16 deletions(-)


base-commit: 822ba3a89c7896b26e4beb70e2ebffb881924dfe
-- 
2.54.0 (Apple Git-157)


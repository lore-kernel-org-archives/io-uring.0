Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797199404;
	b=aKn7z6Qh4Bs91tI/Gb2K1x72K3OnNCA9o4jX+jTqgsYYu/Ti2O3geOmr8WSHa5Ak47kt
	 nkk3SX2/dFy3mez4j0lK6Cb5xOJP5zez718PaMfElRzES2VMZsrcgsSIzHIUG7OxMSZcT
	 i0w+dryVA+OwLVaF7QzpDT9rg2MIG2Tp24akLd8FZAk2Quv4Wu6UG0he2lsmGY3iALriA
	 c4RpfdDaegGZj5c9Crq13WdwnkGebUB4vAl6bag3pwhPgP2qcNjKRq8UFzbY16wl+ZJo+
	 bZ5kWQdTqEvQ8/GTipjUMT6Xavxsm1383Dnp9SWXQyraLaxcGtaMv3kH1U1fEwT6O1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797199404;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=qeA1ulfZ24p/snykNCAI2Wh7mcQg2kpkdUUNcyxVuLA=;
	b=h3mcUv0/MbFe3fHyFvZM9pUS5/SVZu/DeQlZbjCVMvc87r1WhshSMjIBVKtnauqmFTyp
	 eynvgiPXhl8XdV9C8O24PnGq+SeF0Vg+Ow4uS/9VeQQJzxU2glY28OKGC1H81Efz8CRqd
	 MFyhxOhNAiryLgb2weotUsU9il5/Fge4dTu9LcHRWByFtByLtgGGkOceT+V68SFcKth9d
	 Q4acb9Mn59OKpNhM0PrNuhVaQSIIfkS4h3ZdwlB5QZFLvZLddQ7lYYEWWzoeewMO+vFIL
	 MaN8wxDffUsUjeUBHLmSWyMnUqOndMNO5Kb53qVjl52wzXc2kx7Es9dOS+Cd+Oahy2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=qR2p9yN5;
	arc=none smtp.remote-ip=209.85.167.178
Received: from mail-oi1-f178.google.com (mail-oi1-f178.google.com [209.85.167.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FF90606A327
	for <io-uring@vger.kernel.org>; Sun, 13 Dec 2026 22:03:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FF90606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=qR2p9yN5
Received: by mail-oi1-f178.google.com with SMTP id 5614622812f47-4f14642adb4so1253444b6e.1
        for <io-uring@vger.kernel.org>; Sun, 13 Dec 2026 14:03:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797199401; x=1797804201; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qeA1ulfZ24p/snykNCAI2Wh7mcQg2kpkdUUNcyxVuLA=;
        b=qR2p9yN5jzeFmCDqYTlM/ELwhoJrXq3AZ9qIyfB3nxQqXMgY6ha1geP/Nl2yYZZo+6
         6EqQgrf0eRvacc7AMHKdHrbZUnrEfbJ2usWmvqobeRXTb2AOYt/RJc0iGpSgbhHuyQKE
         k+dxfPoLUULqWZgbA9L+0hFfBQR3Q+2a30ikvKgHe4AvCCBjwD7yw1wti6OZP6ffpSgH
         b18rmetwxNqwTVtP96ssNMi8Y9SrY5X3UCFV7YnN/h20Z+AS98JaxLA5EzUlRogORx7k
         JCxocawor+BVDm+UATRe8tMsqdC3yI0sM2B31nietiQ5FYLz1u8iEYx/BFGmrvSjJRns
         uMmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797199401; x=1797804201;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qeA1ulfZ24p/snykNCAI2Wh7mcQg2kpkdUUNcyxVuLA=;
        b=O/3vCV5ncBUjypdZP5pydakeeJUHV9IVRYw4eSKJY3yNnexWpj9xqE3Vma97UWFwtS
         oA9+EjHCVVHRrrDeZwZ7LecBnIN8Mtb3x+/UPXQvmnUi5nry9ZB/U5Vm2ok94K2xTOWq
         /DIsU+5FG2lHjr9PRjL1aJSheDE9ABGGImjU2qsGz7vkd8eFaKUNc2dU+CsLPQB53M8O
         I4g5SKWwZ6cIZ2tTZc90k/2hNkc+6ehaxnKe9iZKZjHUqiz/tXuGjxKqE91un9/XBWQm
         l5TGnd1bUbqg1lwF9kbA/t4T7j/WInYHdD3i5IlxB2ig5GjG0zqPMpr7QAIZ1fA9sPpq
         mm3Q==
X-Gm-Message-State: APuU4Z8NOzB6HzZhQ9+5ZVkOyUl6O6nmP9lsbCURcv1NUZEjWsO/Ik8b
	ZUPjL7V0p+e23e6tsDOoIf7sFOIXx5erfPVe82UEvd6cJ+rG3Lt5aCrPxzVgMpZmViA=
X-Gm-Gg: AZFdTZcNhr2v88jG0NggXdWmSgzWvoaO8774a9FLmpODpVrlMctKWRjuKkuG61Dzu7m
	p/V8suw52r/nXGgN9GysLneozlmbXhhRRLPe/B5dQzuTexOFeya9rbs4XAECGyQ5K8ssiK9MdhD
	D9XHrSJytqtNFRxm3PePO6yBqmiLFng487xOVISbFqn+N7qzHa2Hy1rU/JzlAuVKJJxdsarHvML
	5iwbXm4UsykIpbwNQy8BJbnUkjl0CSDwNLHRxMT/bB29WxLjg+TRhcoFRkHOPmMFQ4buk7DIjPk
	Q7HY54cDzz90hdDjFv4a+MZcLQeTrI+OF7by14k0N0EdHQwk3Oqw6NFDv+sVaKVL8ah4FpDSLru
	q4MdwXh2MmC4fSmNtqIkLdzvHAhDVoVE4KTSdysZtkqg019p5RZHWF82XWAV5k3v5seBl2Poqlr
	Vo+pZqTmvuQImWjJxKFE2BXJ1aTrrj50T3t0wykpjKNO04aoGrZA1Qx6rWW1OBx8cjgr/KzHSJV
	/Pcq3NcBIHlkhJ/wBFctQdaUaN7ZtyhCVvzaTYqfjFCOcSN+2TYog7lv0NvWswCBbHXLycIJ89r
	z7PcIQXL1ZiCEFB9gdlilOZncg2JCOysmUc6fNoactfoop+NDhe5+KM4pLuI6v72QLp/FJOfZTu
	A6MHOBw72CKPvOFhYJ4lPXmxS4LiliZLvQC0N
X-Received: by 2002:a05:6808:c3ec:b0:539:4d53:170e with SMTP id 5614622812f47-57fea1b1934mr6577933b6e.43.1797199401542;
        Sun, 13 Dec 2026 14:03:21 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fe71b0e78sm4156998b6e.11.2026.12.13.14.03.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 14:03:20 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.1.y 0/1] io_uring fixes for 6.1-stable
Date: Sun, 13 Dec 2026 22:03:17 +0000
Message-ID: <20261213220318.2619562-1-axboe@kernel.dk>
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

Here is 1 io_uring fix for 6.1-stable. It went to Linus in
io_uring-7.4-20261210, merge commit f6e920828dab ("Merge tag
'io_uring-7.4-20261210' of
git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux").

The patch applies on top of v6.1.194 plus queue-6.1 at stable-queue
commit 9b23eebc5a2d. It also applies to v6.1.194 alone.

The patch needed no changes, it is the upstream commit as it is.

Testing: the liburing test suite (liburing-2.16-rc1-5-g5215dc71) was run
in KVM guests with PROVE_LOCKING on two kernels: v6.1.194, and v6.1.194
plus this patch and the io_uring patches in queue-6.1, except
"io_uring/io-wq: apply the current cpuset to new workers", which the
tested tree did not have. The patched kernel fails exactly the tests
that v6.1.194 fails (napi-test times out; cancel-fd-userdata,
io-wq-unused-exit, poll, poll-mshot-wake, send-zerocopy and timestamp
fail), all from the test environment. No WARNING, BUG, lockdep or KASAN
report in dmesg on either kernel. io_uring/ builds without warnings on
v6.1.194 plus all of queue-6.1 plus this patch.

CVE assessment, by the io_uring maintainer:

Should get a CVE:
  1/1 io_uring/sqpoll: report an RCU Tasks quiescent state from
      the SQPOLL loop

Jens Axboe (1):
  io_uring/sqpoll: report an RCU Tasks quiescent state from the SQPOLL
    loop

 io_uring/sqpoll.c | 6 ++++++
 1 file changed, 6 insertions(+)

-- 
2.55.0


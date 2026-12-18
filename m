Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612463;
	b=X7ENQ5hTo4p/Pv/lOFYZE/fYbTQn3V09tlxWDlcNhjlAv3bNdLzp/xeFyaIthuQEDZ+E
	 kwO1x2NdfCwvr1/6bKXKAY6JhXrPDZ+zzrQxoJO8pYeB1UhTLKEMUsW2lDH9thyul/wV9
	 JlySsGhfjgCdguVp/DkwApC15vFlQ9JtadsYV7+4VPXH/4GHen8/Qe9BBJC7MXUIzJQvi
	 qzgTB5DrSkCyhlL8mi1rGuzOQR/DMj17JL4KeWx0SpwOIoxUeosQpHbzVaDOlPUhkG3Jj
	 6LS6mkOC6BgGAyF9IRbB4J/TYmqGGP/XuZe9ie00gaFH8o4esr6cfNUeN3YKWgSQwEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612463;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Eg5tCZ+bzMBzI9nRSLiQPj05mf6Sglaa7gKeYaFjo/c=;
	b=jR+pT0POSZMVUuxhE4AMIfJPmXN9A0rW7KpQEMB+bEaga+Nch7dAnwmRCDVvlztIkxx8
	 xlAKG2B1sdYsCOnCGh3J0mMPBPv4GCIUT6mon+GbUmlumjSEIg1FHhMUSIHHFymeto6QM
	 bviUSCMZ1G6tRD2C//Z4duy8ekWM6FuaCLVz2Eh1gkvA9wFdQSDaerIqdCiKMjcL2Iq1A
	 zi0BCXXrwHqYe7olFimJAJdAEl8+MqkIzep/XXNbO5kw7TXjwZn9o/9OqCoGW6inysN8i
	 clixJhjH32mNRY4ozJMADmRu6dxW0upFESNBAE1rhXnTC7f23uVIuk01SPQTgfqSyIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ZWSkl0JS;
	arc=none smtp.remote-ip=209.85.160.49
Received: from mail-oa1-f49.google.com (mail-oa1-f49.google.com [209.85.160.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D81860A2605
	for <io-uring@vger.kernel.org>; Fri, 18 Dec 2026 16:47:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D81860A2605
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ZWSkl0JS
Received: by mail-oa1-f49.google.com with SMTP id 586e51a60fabf-510e2404096so174992fac.2
        for <io-uring@vger.kernel.org>; Fri, 18 Dec 2026 08:47:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797612457; x=1798217257; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Eg5tCZ+bzMBzI9nRSLiQPj05mf6Sglaa7gKeYaFjo/c=;
        b=ZWSkl0JSQj4WR6cjRFzGwBgYPwY9oB5yMSQ2DdcOEdajnMODDtWU3t6DAmyV893ft2
         i+x/mUUaVRZ/sO7jWhsPhFV3TD3R5Hgb7TQfIc7ZjkR5hMwk26RvjAqbni57npaXRtM+
         R1seMyilop5lCL38Xxwpd3Z7ylMvxDnCt+zQ/vHxhZRV85s4Or7lijX9jdFQtxpCpSmD
         HOaa2NdwwmX8jSoufB8W//cylv5q8xfC8XbFFS1tBlPXzR8Bz0eAQwPqprsjuQySSI0T
         ugXDnNAJ9J9mwFDIOrXIPckRmZz5BbAuxSV88rt+5iFU9/IkCWkXpaGoS9IzacOC3tzR
         SB1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797612457; x=1798217257;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Eg5tCZ+bzMBzI9nRSLiQPj05mf6Sglaa7gKeYaFjo/c=;
        b=j4zJFIBiwtFviE8RxiVudsAjxNdHbaFLo1jydRucFwzdxLgO+YVHKO+i5+AOC0dM/F
         Ui2XSZK/bWxRhDqLfJXZFhgT0IlUkf7Bc/l78C4DjSbdSJl9ssn4BCP8huuB3P6XDl1f
         x3+A8NXRTdJwl1YfG6SPFJsCq8ljI9YJ0xgAGNVNpmT9Jm1imlbIIckDXsCTHXvSlFek
         fa447egWHiKPAnqBt+L3Ienu4jHczQG/oPNwlT/Z009RTvttDwl+m2SKhLQ0JWjBQzne
         NHNyvp8a1iSiWij1n9IZBfMNBTS4dsVVz1zfBBE8chkNdovHZlE5faUd+eacME02cRsO
         AcBw==
X-Gm-Message-State: AB4q+uFMi+JTy0awu2bOkQdIwCkmp7Aik7RLxYVdgx7siPMtNqV63BAg
	2cXBsXxfYqKuyF58tq74GJNjG7gxU1CED6u9JLWO3VdWw86gf5JNOMgtMt/y77o/cv0RtPSEyJ8
	WvLv+OVk=
X-Gm-Gg: AZFdTZfJBH+2so3Q9wYGnnsUSt/Byc45xaJm5g3s2L90c34VTntZ4yqGfB8gTtSdLYl
	b3nADLR9IwscXFHnjtzm97qn9+1/y1nGqoOQc3VS6Upzj5fjOCNFDVSyyx2y36CXHWshqaOFf1o
	NUfQvQqaFCU9UCRdBRccBEJSeFqvmYzQ6Uf5gnIVCYJh2JDCdPExhLHWo0GQLbR8Shb6kadNpsj
	IOwkaMuT32+iD1p0EC3ZDkycf0OYA6Asla+uDIOtcTcfuQ8ogxBG2VhXRaHYKBSzPJnyXeZNvL8
	zdnxh8/0MDlRF0NCT6xMuL87wn5sSR2C+G/kXcsEHsuXqf43zL0g7EfqguPQd87ovw3fmamCYr4
	Os7oNyP2Kvlsj4BsXeOCwf8c3Fa9DhcfGJrLGmWxlN102BMaMHEYfcMj1MGY5Uheg0OOWNT0EBZ
	So84l92/9OVjSOmypA684jl68+niFa8i8FJ/Uug75w5DVdwrjcSNzKf65n8fBAsIuxNUC+s27mg
	FlP4xATXLbbw8PRrJAb3waXABX172xNHys5sWFLU0x9sU/ZWgra4TdmjtLefD7XjwxHQmfGib1Y
	qsfyYmtn9kxFhYXMBACnvNIvEA7K2LmLoZsNLV5+OM30qu8D6ibU9leYEW6uc7Lh/GNLcLXYOBs
	Zhi8xcx2ygGFPUpMv5w/p2eqQ95Qg0zvveQP9CTMP55XBmpdbJilyY1hvZg==
X-Received: by 2002:a05:6809:22ca:10b0:583:6235:dafd with SMTP id 5614622812f47-5836235db94mr2201659b6e.28.1797612456990;
        Fri, 18 Dec 2026 08:47:36 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58424b8a72bsm1122885b6e.6.2026.12.18.08.47.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:47:36 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.12.y 0/1] io_uring fixes for 6.12-stable
Date: Fri, 18 Dec 2026 16:47:33 +0000
Message-ID: <20261218164734.4152225-1-axboe@kernel.dk>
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

Here is 1 io_uring fix for 6.12-stable. It went to Linus in
for-7.4/io_uring-20261021, merge commit fa899d500a0e ("Merge tag
'for-7.4/io_uring-20261021' of
git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux"), and is in
v7.4-rc1.

The patch applies on top of v6.12.122 plus queue-6.12 at stable-queue
commit 5a342d11117a. It also applies to v6.12.122 alone.

The patch needed no changes, it is the upstream commit as it is.

Testing: the liburing test suite (liburing-2.16-rc1-32-g7e11ed11) was
run in KVM guests with PROVE_LOCKING on two kernels: v6.12.122, and
v6.12.122 plus the io_uring patches in queue-6.12 and this one. The
patched kernel fails only tests that v6.12.122 fails too (napi-test
times out; buf-ring, io-wq-unused-exit, read-mshot, read-mshot-fuse,
recv-msgall-seqpacket, ringbuf-read, send-zerocopy and timestamp fail),
all from the test environment. v6.12.122 also fails sqpoll-exec and
waitid; the patched kernel passes both, and the waitid case is the one
this patch fixes. No WARNING, BUG, lockdep or KASAN report in dmesg on
either kernel. io_uring/ builds without warnings on v6.12.122 plus
queue-6.12 plus this patch.

CVE assessment, by the io_uring maintainer:

Should not get a CVE:
  1/1 io_uring/waitid: return -EAGAIN for a non-blocking pidfd
      Wrong result code for the caller's own request, 0 instead of
      -EAGAIN. Nothing beyond that request is affected.

Nickolai Zeldovich (1):
  io_uring/waitid: return -EAGAIN for a non-blocking pidfd

 io_uring/waitid.c | 4 ++++
 1 file changed, 4 insertions(+)

-- 
2.55.0


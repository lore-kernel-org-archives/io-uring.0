Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617427;
	b=RsY56P3ef3RkBLuWqefFO56IXjhMGnNJ/IKPlQnxeK0f9tjehjn1w3aKRA4wP3Y3m4GN
	 8dAe2bVYkY96pK0rmkhaJfH0kjn+ucg7cd3MzJQbJhxuOF/2LmkaDYElH8ePL9ZOIe2WU
	 PryRUXKSb0gV7fZD/wtNrB4SUh0+6DKxv/9IK/8zf0yO6oFo7cRbGDt7PcdTsr65m+FA8
	 S9puUAV+FX02b/rUUnAwvVe8Lz3ru0IRcTJhmdLWXt5z9BVt7arjm9qSg+86QKirz7AQQ
	 jJyMPOAVBpKVLk2AX0vqf8B8TcHJkoW5WDbAVhKtJcUcW4UQf1QOQ1//b1l37+1/ZIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617427;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jzrBBojmxcV8uTvhKMI8CXDyUJLe9t+cWiN154CrGxk=;
	b=hAPAO+Bgtpln/WfRgxyGMDAdKVBTH7WcpKSoO820hQYRsSds1FRThU8EvyBYdOe7SCI1
	 R8AiL0+AFTD/+Tdv04xRWMZYdFlsm8llF+eoH0sQTNFwbUNLdXfwE0orVycKDTukoaboP
	 aZ5y09prTFPzKJL5SHgjjWiqIKxM27ESqnmxJhKco1bYftmY2LsKYKKlPUZ23xuULXxls
	 3Rx+nzQRZNY7A0CVNgPPXz8QSB19DT/uktK7DfBiE9M3bTazMBBvU5uyMhUAsxkpBanwf
	 J1L6MatwyKNhaKlxjfwWh6AvuMdE3ma8t6HJLjbg/5/Pi05q5NCyjp1UQE5+URvIUuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IzQ2cLk8;
	arc=none smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 686CD606A680
	for <io-uring@vger.kernel.org>; Fri, 18 Dec 2026 18:10:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 686CD606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IzQ2cLk8
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-921df8ee95bso19976206d6.3
        for <io-uring@vger.kernel.org>; Fri, 18 Dec 2026 10:10:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797617426; x=1798222226; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jzrBBojmxcV8uTvhKMI8CXDyUJLe9t+cWiN154CrGxk=;
        b=IzQ2cLk8rhwuSNy9aimMxEKpF+2VTIqfz3s5zNvjrcRzJCSrCJrroA5yJeEjlEQGtB
         ET2DvSz4VIBFmSu0iqfUEKtfyNLF7JbeI7hyYLgCT3jRCo0fdVPoOKmEeSq3dHz5a19S
         Au8WHudBN0mtAwhS9EwnrbVZPjVYHYDneh0yOOCNH94rR7Laf1OUGKi8LTCpdE3Narqt
         FVUW9+2CZEdEfPgraDYDUFao0pFFU/gVnZSkkVyd1I+RdRNPgwHg6dbqFtkpsBKGS/lR
         wBQx53VZQ5qwq9tokHkgkbutbW2iJ1FxG/GJAVlaAcmJUTksKpVsJBu8BuMjMEyWzp2U
         KRTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617426; x=1798222226;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jzrBBojmxcV8uTvhKMI8CXDyUJLe9t+cWiN154CrGxk=;
        b=XC0MQFXNjFW8+/tarrq0giu4E43G4q9sKIQmAvKTnXrmywOu5udQIdBFovAhK78QO5
         2Cki1rrmlNpcda/a0ZjwHGk5+Cn7lZPW2WAI5aJiK59TjOR/sf98tLXBcacq5S4pIySg
         CM2lVodklpqF7gloykzUS3f+5l8VxwJPHPRkls3n+rE8f0OL1oatvnVbHuOLY8VvpQAr
         UZjbHRtdLR5PwOFS1mAoZV4eY/IbbA40EwitWiNKLGpIvoDwhL+C2xGswCTTYERksmRV
         chhIaZXFoYcrtL2vdok4Sngd5vbBtmlHzg1mHXwo4oYTcPdWRxbW362TVh99FHMdvczq
         30XQ==
X-Forwarded-Encrypted: i=1; AL+hErHfQucLuPkyxjpFjIPdhgxDtV56WuilaPcpz/aYB1lEh1eHPR1meuDwqdWHeF06BLPYqqa8R0cDTg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGeXKfgPXsD5dRAr3rdzToQBHefi+NIbtbbceyR21ytfaF/KPFs
	tGuyshxKzxc61ySFENB3Dq2ddowIcagFyCkYaBvXNDrabgoHTzzgMSH+SiA+CMQcwgjc+A==
X-Gm-Gg: AZFdTZdMO+S5Rqo8ifhHLbYeNd8JWRoajBhR4cLcDiolUUi8TnB0XU/9zobEFD/RDj1
	NVbWhH7iNTTH0QMQ3EwnjUAzYRZaxWLj6dHJZBv/MRRf3RsKp6BB6kxEqAhXJdysHjDk7mwW6XP
	vwOlN25tgADODmCYWXNAv4nHGL9p0GE/TMC3lThNOScy5ePKLW6oUAe/pYPy2t6f0C4sRHkwbjg
	0gj8+o1gc4EsQEYb7mtkFhDOGx2fuPqd/932bc2diS2W4whyOlA99A0hyG1k7OwJbBb9vJ13jaP
	+jz0nHs2svWxZByQcHbiCYFbZ6p9O3f3d0anJTkwfo0liZ9e9sZJHmAzLnqAYBm4SpmLpO5rBSN
	rXiV4OqH4dZ+1ZlNHO7ME06R0RC2M8puSpz2M/u8b23lRamxHqbaoVoMgHKh6W5mAmwCfN8dNb5
	cCtoGn2e5UBeoBz888g2Dc4iNICmYA1TQAQQl7ojJW/Rn3uUI/9oXPf3W26//HowIQHHWdVRTGC
	sCj0qQSeRQM+dz+tiTlhfc/sKjzZTN/+0F9McvB+aZQvI9WaGrIkU7Hy3XJoYB5llEbL3M3DFXa
	uNlqm3juLrO6mNVAnnOs3drwSuedVAJC2JHbgvWzENOJDiFZqMiit24bPYjoi/jcbFSfiEJfywV
	iur26bdGMjZoLlLrW0QVGFmWEVuI=
X-Received: by 2002:a05:6214:5683:b0:924:5b4e:7124 with SMTP id 6a1803df08f44-9245b4e74cbmr85512356d6.39.1797617426289;
        Fri, 18 Dec 2026 10:10:26 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357fd3c9sm74762716d6.22.2026.12.18.10.10.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:10:25 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Pavel Begunkov <asml.silence@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>,
	io-uring@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] io_uring: fix mmap offset collisions for large zcrx and pbuf ids
Date: Fri, 18 Dec 2026 21:10:21 +0300
Message-ID: <20261218181023.118-1-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The two patches fix mmap offset encoding and decoding for large zcrx ifq
IDs and provided-buffer bgids.  Both ID fields start at bit 16 and
overlap the region-type bits in IORING_OFF_MMAP_MASK: mmap() of the zcrx
offset returned by the kernel fails with -EINVAL (and some larger IDs
decode as another region type), while for pbuf some bgids fail mmap()
and others alias a lower ring.

Patch 1 preserves the existing zcrx offsets for IDs 0..2047 and moves
the upper bits above bit 31, leaving bit 31 free for PBUF_RING.  For
kernel-allocated refill regions on native 32-bit kernels, IDs are capped
to the legacy range because the mmap_offset handoff is unsigned long on
32-bit; compat rings on 64-bit kernels are capped at 0x7fffff, the
largest ID whose encoded byte offset fits a 32-bit page offset in
mmap2(); user regions and imports keep the full ID range.  Patch 2
depends on patch 1 and decodes PBUF_RING directly from bit 31 plus 15
bgid bits, rejecting IOU_PBUF_RING_MMAP bgids that cannot be represented.

Compatibility:
- zcrx IDs 0..2047 keep their existing mmap offsets.
- pbuf bgids 2048..32767 now map instead of failing or aliasing a lower
  ring; IOU_PBUF_RING_MMAP registrations with bgid > 32767 now fail with
  -EINVAL instead of aliasing, while userspace-backed rings are not
  restricted.
- On native 32-bit kernels, kernel-allocated zcrx refill-region IDs stop
  at 2047; on compat rings on 64-bit kernels they stop at 0x7fffff.
  Registration beyond those limits fails cleanly instead of handing out
  a truncated offset.  User regions and imports keep the full ID range.

Tested on x86-64 under KASAN on the final series build with raw io_uring
probes; native 32-bit and compat ID caps were not runtime-tested and
follow from the unsigned long mmap_offset handoff and the 32-bit mmap2
page-offset bound:
- zcrx IDs 2048/2049 failed mmap() before the fix and map at
  0x130000000/0x130010000 after it.
- pbuf bgid 2048/32767 failed mmap() and bgid 32768 aliased bgid 0
  before the fix; after it 2048/32767 map and bgid 32768 registration is
  rejected.

The series applies cleanly on the stated base and checkpatch --strict is
clean on both patches.

Nikolai Dokutovich (2):
  io_uring/zcrx: fix mmap offset collision for large ifq ids
  io_uring/kbuf: fix mmap offset decoding for large pbuf bgids

 include/uapi/linux/io_uring.h |  3 ++-
 io_uring/kbuf.c               |  3 +++
 io_uring/memmap.c             | 31 +++++++++++++++++++++++++------
 io_uring/memmap.h             | 10 ++++++++++
 io_uring/zcrx.c               | 22 ++++++++++++++++++++--
 5 files changed, 60 insertions(+), 9 deletions(-)


base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
--
2.43.0


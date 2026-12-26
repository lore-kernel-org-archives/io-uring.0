Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798255019;
	b=oFCw7PhnWKedVmG/tzgKizQwVoY+ZruP7EdDdjWqvCzCBVprrzs+rCTXFqmpqkVZhL/4
	 V2jaBOkS93pyqzlS41+Mhq1zWvw0jK5pf7RPYL8c0DrhSciPDOdwIx7g66id7hIELHDNn
	 AtU99ggvgCm7zHp0lFjlIs7YEyRWLHJbBULoAFbsPPB3pqRugURnaIsuQSpwVe7Fu5dg4
	 fOZC06ZnvnTX+maHJUD7k8aKiEG9KPYwGMnbovPlWVWHuB87pwECXdorbVLl07WD8dHtT
	 5dx3adqjzkgjqK+S/vJDzt7EomVE/ZY9FXqjR/YXUnRHky0q2FboId7ZyPJ7seG6Xgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798255019;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=puYIa7CruT2SuXzk0rkoc3aFeRafdCd1OIgzh9ScDNI=;
	b=L2x/6l3guGPd1+v2P/0/VSjoFN+BdRocFbW+KcKQu6puaLHpRGk7DbTQ6+0G+cn4aqSS
	 /NPYBGzfhviAPGXCHsXw1zFTlvB+y3QjWus8YeMxM0aKPguG7bRvTJb+MUyQ1/Q/tuZuB
	 oek3OV1x6j+kLqJVbszd/2TKI+aV/WU+mgcYprC8DhgrA1Y0qXqq2qeZ/lwm7Is1CFL7P
	 2PGJ3zASvjuWVbopGLUKAgmz6k/LkoOwh+JoD1ZeYewgdjdrdEWNJ/IfVn5bwW0hEqfgN
	 4qrFTHMY9kRyaKarBRu8VoqxybDgqjujGFHdLMfsPBuB4zk8v0jrtMMjSMEmQzVU0rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=tVd9pILb;
	arc=none smtp.remote-ip=209.85.167.170
Received: from mail-oi1-f170.google.com (mail-oi1-f170.google.com [209.85.167.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65EE5606A31A
	for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 03:16:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65EE5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=tVd9pILb
Received: by mail-oi1-f170.google.com with SMTP id 5614622812f47-5848dfa44b7so2073057b6e.2
        for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 19:16:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798255018; x=1798859818; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=puYIa7CruT2SuXzk0rkoc3aFeRafdCd1OIgzh9ScDNI=;
        b=tVd9pILbmFJeQOQcc/DLpgdRlrmpzyByxXVQV3AubdLyqLFdDmKVWMLqqdbTV01g8+
         UECTAOZygHuLCTXRy64PhU3VmCpC/D1Qg+UDDz8YkFh5EG2kTbf0IHmqCfp0+HKyPDtc
         PXVfyRq0VpJTDDG457l+e5j2wg6Nbg6c2SXe7/xKMYOzHEDF0EnCs0Y4Z1pTR31FA9nU
         23xVXF+qJygDFIwciE2C7fbOnPT5v6pYXcqNDMcJFxqijNxpH7yIXcOqzbJ4pnsxbjfF
         qasGPv0qaIg7yOnHCU7eZRJyz/PF/VA7n3rhJt0idxbipZ4lKcSFRgqyrPyS98f1z8ok
         SSSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798255018; x=1798859818;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=puYIa7CruT2SuXzk0rkoc3aFeRafdCd1OIgzh9ScDNI=;
        b=OUsIz0btO1EJgjxMIgQvsjPX66tYkGZnBTxHGrQGVVRWd2GnFyn09RMaVqxhxA2HEz
         w99mHWEOqba0FgWk7ScJ6AyBhchNhxXNsD0U/1BdTGXTczDajE9Y40lSjfLUsD2dxiZi
         YKse7igyLHU5jLSN1DRGzvsL/aHd039qpz8SaqFZkdIvQ2Jp/svgU4gXeSysNzhnQyGK
         m/W2/yqzE937dtE5UAQomGueejvMRCd0hJXMRtb9uHodwb7VWyhSJo9vVuvEt+9dRDAF
         CKSvQNkqkc4Yy1lRVXYExDsLV5VZ6dhPyG1LZ7cINZ8J69syxqtl69KgyXxSbsuyeGjJ
         qskw==
X-Gm-Message-State: AB4q+uF/cy2WdfbTbgpkvx4lAzXdzTCMxI4/jpaIbZedReYMiCdoKWaN
	EdJMexMB7dPeGSyXbP1mvhowoYAO7LHFcywoEj+vMnKDM9qBDcCgDFUD4THRlFQP/ps=
X-Gm-Gg: AZFdTZdXqJyuvCbFgM5WILG1MydFnEzYYdBLVgBOjki2wNCGf6tb8sFNc4c1CSiJ0f6
	XUlWbYjLyp6AtMFKN7GKK7s/nsw2ilMD7yhrBcgHhmkbCp03/Tm1AhIXHNhXKpWzrmDhSVPeAYz
	dKrBIlCPxm9co93Omxf2rX9tzLAS7dgx2aELJpgavPt5gqiowfbwnLvlw5Z/KuRGRXVsg4WKs5D
	lnY7eLVNnxbBeLptGjMyu5CA256hpoHyYGou2xo6ZuJR+sZQz6yjzsX/t1CXZH5XzdFgvLPdYyr
	99sElLRxkaYqZ+vYgg4XsJoYoZPc37+pQFXYzRIqL3GO+EB+RucmHuwG3EJbC+TAmVwfsXBYiLZ
	BnfsEXFSNF3tgc0ppaYsZmoI4EcGYgHSONGLK0g+gI8IvRSfSLDn81UlsE8GFhPnbJP2KZwX+rS
	pCdmREbvCApax3QwyiwfAznXl08DO+psEvE0APf/bO41Sk/IQqT3OJDImJx2JTQK/qT3NIzhI09
	DLrnVhDcseyYeFmNAtKoHAnoEyrgf4SzVol4mIEnOJXvvyZ+v+xX2QCchMWTZrWg0swNa3Mee6d
	YnTcIS9B2lfMXeZ3UgeKnJFLTCue7h9+NOc1Vz+xi5B0BOIAk+2OVBr/1FWcvej9fovGokMA1y0
	a/7fLENeWiR8w0piLNHTsNGcq3et5M1sr5dwwAk/fFl5pLts1DL1j6ascLw==
X-Received: by 2002:a05:6808:1905:b0:57f:446f:836d with SMTP id 5614622812f47-589a2d3c51bmr11111857b6e.27.1798255018394;
        Fri, 25 Dec 2026 19:16:58 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58565cacf9dsm15522647b6e.4.2026.12.25.19.16.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:16:57 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.1.y 0/3] io_uring fixes for 6.1-stable
Date: Sat, 26 Dec 2026 03:16:47 +0000
Message-ID: <20261226031650.3147419-1-axboe@kernel.dk>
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

Here are 3 io_uring patches for 6.1-stable. They all went to Linus in
the 7.5 merge window pull, for-7.5/io_uring-20261221, merge commit
902b6b938e50 ("Merge tag 'for-7.5/io_uring-20261221' of
git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux").

The series applies on top of v6.1.196 plus queue-6.1 at stable-queue
commit c658a41e171a. It also applies to v6.1.196 alone.

Patches 1, 2 and 3 needed changes for 6.1; the [axboe: ...] note at the
end of each says what was changed.

Testing: the liburing test suite (liburing-2.16-rc1-34-geda5038d) was
run in KVM guests with PROVE_LOCKING on two kernels: v6.1.196, and
v6.1.196 plus these patches and two more io_uring fixes that are not in
Linus's tree yet. The patched kernel fails only tests that v6.1.196
fails too (napi-test times out; cancel-fd-userdata, io-wq-unused-exit,
poll, poll-mshot-wake, send-zerocopy and timestamp fail), all from the
test environment. v6.1.196 also fails accept-cancel-wake and
recv-msgall-seqpacket; the patched kernel passes them. No WARNING, BUG,
lockdep or KASAN report in dmesg on either kernel. io_uring/ builds
without warnings on v6.1.196 plus queue-6.1 plus this series.

CVE assessment, by the io_uring maintainer:

Should not get a CVE:
  1/3 io_uring/net: restore msg_controllen on compat sendmsg retry
      A retried compat sendmsg fails with -EINVAL. The cmsg conversion
      only reads the caller's own memory.
  2/3 io_uring/memmap: give ring mappings the kernel's cache colour
      The rings don't work on CPUs with aliasing data caches. A
      functional bug in the caller's own ring mapping.
  3/3 io_uring/net: don't retry MSG_WAITALL receives on SOCK_SEQPACKET
      Records are merged or cut short in the caller's own receive, or
      the request waits for one more record.

Colton Pawielski (1):
  io_uring/memmap: give ring mappings the kernel's cache colour

Hang Zhengyang (1):
  io_uring/net: restore msg_controllen on compat sendmsg retry

Samridh (1):
  io_uring/net: don't retry MSG_WAITALL receives on SOCK_SEQPACKET

 io_uring/io_uring.c |  3 +--
 io_uring/net.c      | 25 +++++++++++++++++++++++--
 2 files changed, 24 insertions(+), 4 deletions(-)

-- 
2.55.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798255002;
	b=eHUDg+fRQlLOFH0YDcE1j7R5SQkeJpMGUTc7fHQIDdUfX5JP9rsnhWkcvOudQRW1dYbf
	 j4SOkQjZ3GN3S5kU3/RxPfqaDBs7Kj4l7CNT8qfuB0uihXciFyzd4/IAhSGaF2ANOlY0j
	 Bg58eh0dCM1kO8ZxCtT20zK/yKPPApgmkJi5XM4ui2J9QPqtMXKZAPXwLHdK4uUfuKxrp
	 jsAHEfGWqfq+hlOPbfRlALnowYlDHICkc/5HAkYYt996vxpELD6Diy5j9HQUUNKAJA/WY
	 +0j8DIMY5BR/l7cqBHORToLLc5s4VDDhyPp9vgeMywgFBWTRYUpjcMKPoZqZjmZ/T6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798255002;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=m9Z6kkk1Fa2rE7Gz6UeHZcDiKRzeH80Ib8O0+pN8YAI=;
	b=wmD6zQ3+ndlKTXQlEHnmZ9Ywnt7yarn5XWswITDiaKdo2fh4D1we92LdCL9RSKh6tUWx
	 TPC7Vc/ltzV9N6h3jcgyRhFxmACKtzyAGMtmDVXINEsDCD0uAVq/4fBO2WcJXV36Yd3RV
	 AQC6dJe460wRM6E3i3dmeGOtIjI1l/WgbdaBiBjELLVwBpxFMiT0vUr0Bhj/ELksqItYc
	 kyMepTjXCHXJUV0SwQX/61UigtcNIqbeaARsV8YxyBnDmLFP/VPE4gQFIObogWW3xarBg
	 ma/zB8uqx0xQa4w2pAgisc2TU7+xxlAWe54jZA8Oda/4B1wcvhg2TFbJe1DvoyyQL5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Jryfp9ud;
	arc=none smtp.remote-ip=209.85.167.173
Received: from mail-oi1-f173.google.com (mail-oi1-f173.google.com [209.85.167.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D25F606A31F
	for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 03:16:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D25F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Jryfp9ud
Received: by mail-oi1-f173.google.com with SMTP id 5614622812f47-58b241fef78so1671909b6e.2
        for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 19:16:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798255001; x=1798859801; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=m9Z6kkk1Fa2rE7Gz6UeHZcDiKRzeH80Ib8O0+pN8YAI=;
        b=Jryfp9udJYAf/y2gEjQZB2LnYaYioZZDkMYcFTD2+7fT/Mefz4nmlf5QXNDv0c7K+b
         u/XHaiCsoQjs9Qjys3o6Ax8AYrFWmVfBrwnV6O/0xGFCmRoKWbSDIiVcncQXqJoO5/zJ
         /tRYKyUKAw8DR3tLQujD/bqSFPJX1JsI2R/K+6E7CgBNawB1UC2y8BrVRm3q6ed2kxGn
         tAv+RrBiIhd9s4S5DZrnF8qVER2te7cdqZ+7sKYf3Fs60nIV9x6B5Mtb5sjHIBZyo/sC
         EV5SJbDR4W6bXiv7sdyd6f1SA0COzYJvSn7QHeqz5N98W0fWECAVfndtt2edO45A5oNx
         Thxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798255001; x=1798859801;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m9Z6kkk1Fa2rE7Gz6UeHZcDiKRzeH80Ib8O0+pN8YAI=;
        b=s5mNV/TrpOEOghAQsYqJXoB9ELsonxFhiXbheQC8iW7EKtiNLZIqsboiYUFQ1Cb+ab
         KJGwXRl1DntwzFgYmpWamr6ehjcIrY0vlDW6d1sYb49YOAvaRrCIlpS19q99asMDSVNz
         3MwWEoenkazQPw9p4Joxu9wT/CyKRmgV1Nle1vTVTvloR/FciBGsDo3NXR1POluJDhRc
         tpOXZrkD4sEBoyIwYXhvsOkooR5opayC6T5v3pSo1aq7YEjQWaF+bsNGg5psDSFsknkJ
         nYwNRWAFDKk9C7OR/fuQgP/g12Sbi6/SdWhTRKqfx+YUQx2q8wmzEAHxl9JRh4q/ntJf
         bY2A==
X-Gm-Message-State: AB4q+uE35DB3+Ci3wMKPb68nxjoXjYMLYmP7CrBv8Up6y/GDnfAHz0c2
	0QUd1XoeBrt0e/rACBBy27QjASD+NYfs6LXooCBipxgjDIJU9PsChhXmXyOkcM5Wl1ECTtXBDh5
	0MYh+/QY=
X-Gm-Gg: AZFdTZfnRRsbzjVXlHlKhsuEPhJ1AQjecUI2z0kSD3qHEfE/tnFWOlcQJcJ617Eo0RT
	A3djxQfH6JwrkJ3Ca+zBfbMVmSIatlkzn7QcRybT1kVZ/subusyhUKoVc2XKd3fTwY88RBFj0Aw
	JMhEM+uPN68z9ShBkjWyemIn5Av81+Ah5jHBlPiqZLOUjDwUByY6lAM9/XspozfZ/tN+qScMnp8
	wB9GvfxKUrl/JYU4+8bUrLNuxqgyewyPQEeW+AKHgGc9Z0XJiF377urmhn7o1PW149lqFSvZbZe
	BwVemtBoyovIjAgep8S+qvvtpkSTShm377mG1hSbQlHsaww+DyShJstuxXRJrf2eXbIJueHlMQY
	ZdPF9lpf3l3s/GsOdnjbl0164Li7onbNSX2+3zbZXw5MO/Vh8WemJVWB8Nuio/gW4p0SGnVM91K
	OIPMkhS1DEW9sl6Izx6YpOgsfmLTsvuRjqXtVjgdPDJxjaezUyWwW0S065zfn79PzKPCwPyLROg
	Jy/XDtShjsP5ccViNtpgpJWGeGSEoQ1hjVIdJ0FZpVdnKbIabPhvyAY7/gIrDdafjV+S1fibbI2
	HW4N7aypqqQOqlCKhV856GX5HQtdEhmtqfmx/taVZvozJKDfTrPb79uxXA/M3SIOOzsmQnnDozX
	uxPqN+r0DW5NesTebpfC2gBKRsdfcCjZfU3Qg/5ru04hbN891g4fRBAV+qw==
X-Received: by 2002:a05:6808:1b93:b0:574:524d:f24b with SMTP id 5614622812f47-5899d7b4002mr12510288b6e.11.1798255001178;
        Fri, 25 Dec 2026 19:16:41 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585669ea5d0sm15222319b6e.11.2026.12.25.19.16.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:16:40 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.6.y 0/4] io_uring fixes for 6.6-stable
Date: Sat, 26 Dec 2026 03:16:34 +0000
Message-ID: <20261226031638.3146773-1-axboe@kernel.dk>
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

Here are 4 io_uring patches for 6.6-stable. They all went to Linus in
the 7.5 merge window pull, for-7.5/io_uring-20261221, merge commit
902b6b938e50 ("Merge tag 'for-7.5/io_uring-20261221' of
git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux").

The series applies on top of v6.6.166 plus queue-6.6 at stable-queue
commit c658a41e171a. It also applies to v6.6.166 alone.

Patches 2, 3 and 4 needed changes for 6.6; the [axboe: ...] note at the
end of each says what was changed. The other patches are the upstream
commits as they are.

Testing: the liburing test suite (liburing-2.16-rc1-34-geda5038d) was
run in KVM guests with PROVE_LOCKING on two kernels: v6.6.166, and
v6.6.166 plus these patches and four more io_uring patches that will
follow later. The patched kernel fails only tests that v6.6.166 fails
too (napi-test times out; io-wq-unused-exit, send-zerocopy and timestamp
fail), all from the test environment. v6.6.166 also fails
accept-cancel-wake and recv-msgall-seqpacket; the patched kernel passes
them. No WARNING, BUG, lockdep or KASAN report in dmesg on either
kernel. io_uring/ builds without warnings on v6.6.166 plus queue-6.6
plus this series.

CVE assessment, by the io_uring maintainer:

Should not get a CVE:
  1/4 io_uring/io-wq: don't change the io-wq CPU mask on CPU hotplug
      CPU hotplug changes the affinity of the task's own io-wq workers.
      The cpuset is still applied to every new worker.
  2/4 io_uring/net: restore msg_controllen on compat sendmsg retry
      A retried compat sendmsg fails with -EINVAL. The cmsg conversion
      only reads the caller's own memory.
  3/4 io_uring/memmap: give ring mappings the kernel's cache colour
      The rings don't work on CPUs with aliasing data caches. A
      functional bug in the caller's own ring mapping.
  4/4 io_uring/net: don't retry MSG_WAITALL receives on SOCK_SEQPACKET
      Records are merged or cut short in the caller's own receive, or
      the request waits for one more record.

Colton Pawielski (1):
  io_uring/memmap: give ring mappings the kernel's cache colour

Hang Zhengyang (2):
  io_uring/io-wq: don't change the io-wq CPU mask on CPU hotplug
  io_uring/net: restore msg_controllen on compat sendmsg retry

Samridh (1):
  io_uring/net: don't retry MSG_WAITALL receives on SOCK_SEQPACKET

 io_uring/io-wq.c    | 68 ---------------------------------------------
 io_uring/io_uring.c |  3 +-
 io_uring/net.c      | 25 +++++++++++++++--
 3 files changed, 24 insertions(+), 72 deletions(-)

-- 
2.55.0


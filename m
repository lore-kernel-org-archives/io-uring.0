Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797199424;
	b=MAsYWK/xlo8oCa72aChYz+1WyjghpW1qCkr7/q3557EhCcTS9wIcwPwDcbWYjeOmlRYh
	 G3C93A72SxhgJortE14FMTcf9sgxKv32HB4oRNoj0qvXUflFn/yRsyqfbtQtNAUpk+w9c
	 yFLk0VyubKaaXaSpk+FFSFg7x/4mQHeNzG3kUd/47sHEWC+/QRF33sPL5IggsOYZWATFz
	 8LlxyBNfTti/BR5nN6vlUjfwtgwN18Phn9OlewZyDT7sI7hGXtJpLespCjyv8Pk8OzwkD
	 ZCQ+NTqhNI/8WmOA9LzzzibWlkcpXftMmz8zfOqFp0hSJB1RHtoe+hGtdIqH5eFTLhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797199424;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=wHqZGQff2K0JbjXt5jG2PO7fdPmlhrLQWdr8gZjtpd8=;
	b=Mf9iDG9DfMKAj6tQx5PrpMRejO8YXcpP8CxNlxtE9N1nnG4OUxAXsxY86x12ZKknvkIi
	 pgRlCU+NhjuuhZ6BMPn/MXc9KknmfE+Uc+6TDIglolJ24nsuMjm7WAwOSK8+Lh385mFTJ
	 uZ/hsWU6kun7C7nj44MNFr9yu0avCT3DnH051ya9lmXQwxTW2DXqFhRIBeKRT7/t/NrKR
	 rg+ZSMQiupU7C/pLGWl7Z9j4vjGq2ITFxdjjCY0MPO5oT8lTiaYgGqbxBn9OctlUrvnn4
	 wC7wzJIZG0n+dbptkmP2eK5E5r+qK/vsIL+gKhgDMB89xthkglh07wXoXlH/J0ReaSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=PP5PYrsW;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11B08606A329
	for <io-uring@vger.kernel.org>; Sun, 13 Dec 2026 22:03:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11B08606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=PP5PYrsW
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-85a5455bd3cso1715367a34.3
        for <io-uring@vger.kernel.org>; Sun, 13 Dec 2026 14:03:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797199423; x=1797804223; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wHqZGQff2K0JbjXt5jG2PO7fdPmlhrLQWdr8gZjtpd8=;
        b=PP5PYrsW5OkkVAxgd+2KBHHdHjlnixakzm36JRtVNvK9tbRn1cHIbTw1QC04bWfwDy
         rirPSU2KezQBXJVdjEvJnp8EURKWy66CJkBx9jGwP4V9P+fivHcaJyyP6G57uMMCXFzy
         dksFklH6JZYFm2SGSItrriFA3ibNblxa722c+eYa0RqTzSht0xaAFMDHJdQAT28LfX+y
         P9TN3V9D4e3E7C00UV1FpTmoN+bb73DD9hIDjVH4gdt4KjSlV+bavS7gjrKmxURdjO4W
         CzrP8BRqCtoX/zzOlmhm6qcpLfWQ4MCRk7F6hlkSfQBkNRGpjrt5TRsZN4LHxw36HqaY
         kINw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797199423; x=1797804223;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wHqZGQff2K0JbjXt5jG2PO7fdPmlhrLQWdr8gZjtpd8=;
        b=aKclBx8WlFcniLeVT/fxj/qWDwFVRoBpntLs/lPpYbBtT/6FWP1MTdAv38LvUJarE0
         zqMpSWGVnj9bpC3N1MbGkBk81v6b9w2kfjDiwcH/15An66JahDMy09AlCP5odGf2ZbP+
         RoDVGWiy751gTZs+U3Nus7xR7icTLDKeDav61dM3O4c441EK0/uUQ05iomlnfR9dvzlp
         7oYgHsjlB0bOrQDuj19A/M6fWR2ggg9B6x+2yHPCIAZBzEOisbXcQ/S4y5CEolVwWXl1
         fpic6PV3V8IpIHl859sM/nOSN6jjib38QTeg7zieZ9XAHwNrPmuvv1wd8RDPceHLjB9I
         v4gQ==
X-Gm-Message-State: APuU4Z8ZCMDct8DY9E5j8D4X0KxTeOZ2wsVKcEC46yXBm1fcCYNHHbfW
	Tetm7Yf9KDDsb4jjBnE/Sqd1YENiSgNCJMpmf5aJx0jm6MOEDVUUAtwTZkQ2EokY3LE=
X-Gm-Gg: AZFdTZe/hyqdGzy5oizsQGunpbu8sqBLc7atPFHB6G95/5TI0RBCTd65ULGNf6NbeGl
	B8ksGz5kioiJcGB2ez+HiwbFzY81dL8dL6aYaB1M4Ug3OG9qtbTrAfssh5/9MohgTBjo8OVhdtW
	77g2MWznnyRFPxLYKfxNZK2pMrf+UvNDasX21+u4enCY5f1c2op2/AGiY0ejbRb9oEvSBWG/fid
	aKuHDGQHy21BuL5j7N0FodxHanI9Z0LxdGcQ1w9CkofLZztDVkeKzwptI3tzvlkQdJXzt0khGo2
	pLB68fb1sbIjC/ZHH9htdjZlg7jFRCDqRDOm5fDoDQvhsSW+er6EVbASLXxJckjtoG1B0mNUiH2
	AaQSEc38tWR1A1dWwa2+cSI4gH61CBMOTw93H0g8dZHpf+/SOpLczlfR5MEZmDHSNQhW0Dkxvmh
	UZt43XQRHv/QStKvMH74pQIiPefHT3g6aJR6LkRbCI1M2VCvAR92ILIPRdZ+13vLSVZIjXNYNcz
	Xlgi1TK1xEE8pX3KJIZQfjPZ8/y42tiLEvntry7XUYP1et8V+XA5ImRXn82lUacdEvaKbBGcLyN
	gcpqQuUPaCVUJxPb5wi3p13meVf81AJmQFn/FR4PzylonOeq3jyq83ZAq3khGxpVfRzNVywNMaS
	ICvN8wnd/yv0SWUu0xsU4HFcoR4h7UagF/WBu
X-Received: by 2002:a05:6808:1a28:b0:567:e971:200c with SMTP id 5614622812f47-57fedc790c0mr5995747b6e.41.1797199423062;
        Sun, 13 Dec 2026 14:03:43 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fe7137f67sm4774028b6e.9.2026.12.13.14.03.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 14:03:42 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 0/3] io_uring fixes for 6.18-stable
Date: Sun, 13 Dec 2026 22:03:38 +0000
Message-ID: <20261213220341.2620734-1-axboe@kernel.dk>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Greg,

Here are 3 io_uring fixes for 6.18-stable. They went to Linus in
io_uring-7.4-20261210, merge commit f6e920828dab ("Merge tag
'io_uring-7.4-20261210' of
git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux").

The series applies on top of v6.18.67 plus queue-6.18 at stable-queue
commit 9b23eebc5a2d. It also applies to v6.18.67 alone.

No patch needed changes, they are the upstream commits as they are.

Testing: the liburing test suite (liburing-2.16-rc1-5-g5215dc71) was run
in KVM guests with PROVE_LOCKING on two kernels: v6.18.67, and v6.18.67
plus the io_uring patches in queue-6.18 and these. The patched kernel
fails exactly the tests that v6.18.67 fails (napi-test times out;
buf-ring, read-mshot, read-mshot-fuse, recv-mshot-limit, ringbuf-read,
send-zerocopy, timestamp, vec-regbuf and waitid fail), all from the test
environment. No WARNING, BUG, lockdep or KASAN report in dmesg on either
kernel. io_uring/ builds without warnings on v6.18.67 plus queue-6.18
plus this series.

CVE assessment, by the io_uring maintainer:

Should get a CVE:
  1/3 io_uring/sqpoll: report an RCU Tasks quiescent state from
      the SQPOLL loop

Should not get a CVE:
  2/3 io_uring/net: recheck buffer exhaustion after bundled receives
      The caller's own receive ends early or returns a short count;
      no data is lost.
  3/3 io_uring/rsrc: don't coalesce folios that don't fit in a bvec
      6.18 caps a registered buffer at 1G, so only the offset is
      truncated: the IO goes to the wrong offset in the caller's
      own pinned folio.

Jens Axboe (2):
  io_uring/sqpoll: report an RCU Tasks quiescent state from the SQPOLL
    loop
  io_uring/rsrc: don't coalesce folios that don't fit in a bvec

Tomás Senart (1):
  io_uring/net: recheck buffer exhaustion after bundled receives

 io_uring/kbuf.h   | 12 ++++++++++++
 io_uring/net.c    |  2 +-
 io_uring/rsrc.c   | 10 ++++++++--
 io_uring/sqpoll.c |  6 ++++++
 4 files changed, 27 insertions(+), 3 deletions(-)

-- 
2.55.0


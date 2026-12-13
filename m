Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797122197;
	b=eik/27fbNwQIPq95WDeaBHfWzhOqkJkyMmH2wAOwqnMeYwZUjkcGLE3kAsuF1r6esk7m
	 IcrB5aMez/5mmpiSucZcrurNLc0ZHvd320HDvGOwJPiz3N7+YcUXjbq5Mjg06rxZT8XIe
	 XyF16T/zIjtlTkGktCtDNaM93bmU5YvzxCmWNzck492xFkcGpq4Y/noc37FiL9DXc1HMM
	 b9kSf0E0yYlCIY3V9ZeKQgOYjgN7TR3CmVEX6MBTxToWFuBmnt+bMgJJK04t+rcp9moVu
	 RhXrzp3tIRC3OtHwjwd1jFXa+3jOda8QMzR5o0PMixJA/x8f1EoQKCZDMRe9KQT18KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797122197;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=J8+p12TFv8chuublNVfJDgBlLhnAOAIcnmPr9T3WguU=;
	b=NaxI55JAXqO2h4vcMnah7RtOCo+ZvaG/qjBEYhn0pZW5ooZ8DRcEYxCh2BwSYF8QrMBD
	 OjbJQDWByXZ7EQCiT0ns1W+Gtmfib7l9GG55BBHz5nqL0PW1KsbiDf3jlczuCgHqppl0M
	 uJXNNgk6pbCdD7YomO+DpduoaD3LqYosv1L6r5PO1xNCYkoExkANicJTFCwhnuLjSD684
	 NxlrLzyHQDvQfkxJrP6dRDyi0jSze2CyP0/yVCl6xmscdmU79d7XJJPoR8vCxqH4fxbl5
	 5MsK4tspEs0JTmaI/2vV8Mh/6RCxQnIIx8PdVpOJ2kpUDFrSqw2eCFfud/57RRN0KJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LomtB2AK;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36B8A606A32C
	for <io-uring@vger.kernel.org>; Sun, 13 Dec 2026 00:36:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36B8A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LomtB2AK
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f04bea9a93so19882875ad.3
        for <io-uring@vger.kernel.org>; Sat, 12 Dec 2026 16:36:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797122196; x=1797726996; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J8+p12TFv8chuublNVfJDgBlLhnAOAIcnmPr9T3WguU=;
        b=LomtB2AKmNQJfqdKuXF+dxmMrjw5QlzA06D3tzQaOPawNCQrgitR2nn9xst/VoEaBr
         hG6kYOxLSTQaGoe2dj90L3gE3UxJWUQ2qNWCjEP0/sRVCadUoV+GUu4f9fmk1MqtsBGH
         J79QcA9OAOA7Uuqj4ohboKXLPwIcNu+NtZY64VPsi8lQHpbGsEm9JdkJSQK/ogo6Lk3H
         bkTW4j0ky/8GBENRrIloDkmnQkiAjcwzyoYzt8j7oAGKgCuNtWWk5kKl5MEHeMO6BOI2
         FjHQ6X2O2UwITJ+bo2NchzEXZhAYbOuzy0IHwe2aznL8OYtl6WBB9dy/LoSgZwIx8K64
         9tqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797122196; x=1797726996;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J8+p12TFv8chuublNVfJDgBlLhnAOAIcnmPr9T3WguU=;
        b=LMSzTVd4KyruF9tJ1RJY42hBki5effR/KV+XDD84Drx7Vzb75GIWHSzjkZFKCONSK0
         oPE/ZOorLHtS2othKAguplsN9+EoX2Wjcmj3x0xQJaL02hPMQmPpRH1+McIOdR+uw5ic
         v78ywZczzunLgpJhWKA4zg6ujKhMfLOypd4eu/rIkLMBDTrUd6nNrbl6/hyz5ZBM1+Hl
         iE81nvBVpmpoK3o0yg5LvXy5S7LdXtwnhzvIYbwT+GwTvHUjOBgvyoaBRayR/gpPHdcT
         +PziydMZ0zbRzdj6gAzBHToMX1U4k509ZYON+NG+4MGIpyDIZ9BGo5sq27GW9R0iC0zP
         6sQA==
X-Forwarded-Encrypted: i=1; AL+hErHhJ5Km3C0m6agxbVSNwOIGuQzpYFWHdxTuqi59BIU8XgZ1tdAvRz5VmbtrlZ9onrWL2oLOkfx0gQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFOshnwwMikLYsb8nIYCAuFj49yO8aOet9F4yvMLIO8vfvZaMIx
	xwlCSGPlVm0ozzyFzmcWU7tw7Yd1qLBHC8N7WJyryQQKraa8IpwzFJcz
X-Gm-Gg: AZFdTZedbjKZmeux2EaihqHgJ+VX6sKMyqscGmdvMquITMyIZOsc7mwI0d0TZqD6doT
	Bkktm5JLgiunaDqXWdDYRwTnbbjv8m+q7LAfjKxXxi1y/hPGf+SUPXrFne176tmp9FrQCR99PQR
	HuMch1ES72breul85AZQiZND2+ojyppxmdo73dPjsQFI/+NXqdksk5KfMZafbweAD21L1nR96fH
	glEE+nbNyckz6lSK1m7gY3vxPQfpvMWO/4VqnF+Ui+CE7EgCm6VaQDlhc0rQgw3iwJlsT0RIxmp
	Xx4qgkMVv/IDDiYCrtN2n6c2u545q7AC01fbCcK8NoBmdos51bfCweSsG/icN9URjaYIpM7LndS
	ZDaXJhrldGVpfIcPFLO627935bk9Sc0Ni2dkkN+I5rxEjXHlAi6O9dLQcbbO9wMDuz8cocjPhYc
	oZuDiou0h1wOZH3xKa7aJTLPhxMfYWs0IyHPouNsIWpTuka3eUlxZVxMfszHmvPXaHnylEfw7qr
	MMvkDaC+KMayrT1DAGhbP+zFwTEv0CwOsQFCdAUdKp4wjxwAjZCMpFAN7LynoR393m/W9sfyLFk
	JeqUbDRivu5S+XSzCNaV23PfWNqlL1y8L/fABcxAboAOh7Qj040=
X-Received: by 2002:a17:902:d548:b0:2f4:9703:a118 with SMTP id d9443c01a7336-2f4a93e8df3mr16571885ad.18.1797122196483;
        Sat, 12 Dec 2026 16:36:36 -0800 (PST)
Received: from localhost.localdomain ([2a09:bac5:55f0:18be::277:27])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b9c04dsm9360165ad.62.2026.12.12.16.36.21
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 16:36:36 -0800 (PST)
From: Ding Feng <dingf3ng@gmail.com>
To: Jeff Layton <jlayton@kernel.org>
Cc: linux-fsdevel@vger.kernel.org,
	NeilBrown <neil@brown.name>,
	Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Jan Kara <jack@suse.cz>,
	Matthew Wilcox <willy@infradead.org>,
	Jens Axboe <axboe@kernel.dk>,
	Benjamin LaHaise <bcrl@kvack.org>,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Chuck Lever <cel@kernel.org>,
	Miklos Szeredi <miklos@szeredi.hu>,
	Amir Goldstein <amir73il@gmail.com>,
	Tyler Hicks <code@tyhicks.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Jan Harkes <jaharkes@cs.cmu.edu>,
	Dan Williams <djbw@kernel.org>,
	Vishal Verma <vishal.l.verma@intel.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Suren Baghdasaryan <surenb@google.com>,
	linux-nfs@vger.kernel.org,
	linux-unionfs@vger.kernel.org,
	ecryptfs@vger.kernel.org,
	linux-cifs@vger.kernel.org,
	codalist@coda.cs.cmu.edu,
	linux-block@vger.kernel.org,
	io-uring@vger.kernel.org,
	linux-aio@kvack.org,
	linux-mm@kvack.org,
	nvdimm@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-ext4@vger.kernel.org
Subject: Re: [RFC PATCH] fs: report writeback errors to fsync after a synchronous write
Date: Sun, 13 Dec 2026 08:36:11 +0800
Message-ID: <20261213003611.85837-1-dingf3ng@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <9be145a514f2d784195d978bd2e28ed2613c1fd5.camel@kernel.org>
References: <20261212150819.32498-1-dingf3ng@gmail.com> <9be145a514f2d784195d978bd2e28ed2613c1fd5.camel@kernel.org>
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

On Sat, 2026-12-12, Jeff Layton wrote:
> I don't think you want a separate errseq_t for this.
>
> What we should do instead is just take a sample of the inode's errseq_t
> before doing the synchronous write and then check for errors vs. that
> sample after doing the writeback.

That's better, struct file stays as it is. I'll do that in v2.

I think the sample has to be advanced, though. If nobody has seen an older
error yet, errseq_sample() returns 0, and errseq_check() against 0 would fail
every synchronous write until somebody calls fsync(). With
errseq_check_and_advance() on the local sample, only the first one fails.
fsync() still returns the error, because f_wb_err has not moved.

> The main difficulty is that the vfs_fsync_range() call in
> generic_write_sync needs a mechanism to tell the ->fsync() op not to
> check_and_advance because you plan to do it yourself for that case.

Would a flag in the datasync argument be OK? It already reaches every
->fsync(), and the filesystems could pass it on to
file_write_and_wait_range() and file_check_and_advance_wb_err(), which have
about 35 callers. But many filesystems test datasync as a bool, so they
would have to mask the flag, or an O_SYNC write would turn into O_DSYNC
there. Or do you have something else in mind?

By the way, QEMU can hit this bug. Since 10.0, with aio=io_uring and
cache=writeback, it sends plain writes, RWF_DSYNC writes and fsync on the
same open file. When I made a plain write fail in writeback, the next
RWF_DSYNC write returned EIO, its retry worked, and the fsync returned 0.

Ding Feng

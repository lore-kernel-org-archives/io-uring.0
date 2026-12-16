Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797393036;
	b=qM/dQ+bNLMeyihlelsycMkDIFKIpTIeKCE8A1Vx17IGQgZRDiJdK96xsn5ssXKUi6N6E
	 sVIZGQtwLSljsQNhDhNhAAeEQF7b0TTMajFBYpZtFF+tQdUPC/2J1Ayl7QtWVJ0uW1xgb
	 ewfuJo1yGxX8ZTpeRgwTUyagAUencC649tJEpG7RE63V6gUuy/6szL65nJu+KwfHJUtdg
	 QM0ofonhnEwnMRtq4dR+oR6DKygDDO+edRq7V1O8RKdjjbQCs0wXTrr0qVKtT5hlI7L9i
	 0FO0JWrh5Ae2LCvPwkmgWUtKWpTUkOuDryUIJDF5HYa446cYus337hNHdEzAxrR9C9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797393036;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To;
	bh=bjLonl3I16cI+zMkXks/SQBXjxPNCX1rzCaqMvMpHMU=;
	b=gFpPGjYqmTrT8GjKMTqJtg2ju6rSbYzVMfwSkQnh6EqP/ABUDTzC9oz41lFr+9Botvd1
	 LDwtBFsz1Aiyt/aGDqfBjHIiIfYTodKXjbyv49izk9/tnzZWidx5ZmX5jzAveN1PE/Xxo
	 Ak2nbPvVU+pi3g1Q/rD8KME83LM1VFWjw9oUl+jOZ0T9qiBgmlQFY9rmX35Ukvft7Rx/Z
	 imEZaUV04IuBwlcznAd9oeN95FIniTpfswVKx50rcOKviTVSgF+AM9wWIsAB0d8PZVFcq
	 anXcaxOlOdgha87bwNOjhI5gB429qegvjFMzms8fLK9yvX0+L0pMsIHGoSDI9nJNriw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=xAqCka7m;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCC9B606A31D
	for <io-uring@vger.kernel.org>; Wed, 16 Dec 2026 03:50:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCC9B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=xAqCka7m
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5d5df1f13so1269590c88.0
        for <io-uring@vger.kernel.org>; Tue, 15 Dec 2026 19:50:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797393035; x=1797997835; darn=vger.kernel.org;
        h=in-reply-to:from:content-language:references:cc:to:subject
         :user-agent:mime-version:date:message-id:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bjLonl3I16cI+zMkXks/SQBXjxPNCX1rzCaqMvMpHMU=;
        b=xAqCka7mG587W9tKn85FrAyORCfT+TfuuEglEjYvCa3F3hhqqBwAdQGkQEEDT1UGOJ
         jO7jstACagyaWbFXbEk0mZdhsno2e/qqo56Xn3fO122aiElgL62dWRa5z7jana20V9hn
         U4GZK5lu5lae1kc3UISUrpz0AXzcxn0HchGtOQnYMJb+ZHHiHtZ1XPWazhXoBdIARG1O
         CNH4cSSMyykHrMU9zvigryQwMlkU+N0ChP6JwKnDeSaBvHekfja5sliwS6t9ZOsJvmEl
         AuFNvB8rTQvoOe4QQI6iFuOJXZWOILVMVgMH63engaAz2+P7V23JxJH0M7smBPigipd2
         76wQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797393035; x=1797997835;
        h=in-reply-to:from:content-language:references:cc:to:subject
         :user-agent:mime-version:date:message-id:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bjLonl3I16cI+zMkXks/SQBXjxPNCX1rzCaqMvMpHMU=;
        b=iYPYvvsEnNmvQaUdpFu3dg35YsxXocPOkAeP3Gv/jBWoMAqlVRsLucZVLmlk3tJQ7e
         fM48wLMMaIUw1u/MZfLkKH280KCbUN6iZjBrm2dTtS7t8i6y6g2tmZ1EePAIG/i4lS7A
         NPEI3aFaWE2gSJW3I5n4jzj3ZofYfyBM/zrZOlpg4ZYzf7MvLthT1CL8PJI9Fa7PNt39
         mgMxJnvhJE43oFSdr62RZ4VRFKXHAFYwRv5a0p32HUanYsTi5Sl/TsGAlu180vNPnUk0
         USJX0MKaMd2UWMGKrbyqc5gq8rrjdXiHkoLenIgpxs/fMnmnAaMeCk8sCc3HZTVK87PW
         LkDQ==
X-Gm-Message-State: AB4q+uHV3xucD/ayRquAO8Evdf41/S/brmh1wKi5MW3HOURQG9QeRjmj
	qZCYC0aGu89cUTwlYkbkU9/H6Wm2PeWpItEuCn+9xxCJYuTwRjlqS4wZyLXUUbAV0FVvTPxNREM
	bgz+WDA4=
X-Gm-Gg: AZFdTZcGVvodginBdwboS34rEjs3f6eOVQO7I/8o2KK/M/zSjOSwISwpvHhz+cMAWUQ
	bOV0lt2HXiLYqoboj/2WRCQgDzE4JmhD9+z2Cd1ZFHy67KyXBGlIWqNACzJQF3nelOk4ZGaj0db
	+pzFcQwbZnUGZHevgaOCtk98N/Py/vo29+YEDebsiTwV2//c67OOGqY4511rA0btqzxAPcRfTm2
	04lLLsmXesYTokx0D4JFv4nNirde1gZzBFUMwRIkS9hFavr4DpCTrWIEgs3/TR7XRt9b+dGIlpv
	EO/YFLciYaLi/tjhvVe6zMmnnGqrLziSRlnfNlCxcKnismmuZoALV+3A0TThDfEZDoaWAptxKeH
	dy6JNgFFzsvBKoNNMFdQbZ3UdcFWjUJV9G9SQAwWf2wOz0fNQkzrJHObdY5zoRCzvR8VNOmI1Bi
	MMoR49tiujXNC+/u5qiV8ALNlmhZ8if8FbSz3dkWEgP+tFD2dBWtVKGIo+YEEA68uMrgfv+JBP1
	AKvZGGmxxXsnLU5/OYTJd9bf4OgHJALT3503PAMb0uPB8YxKzTBiVhzsWGJNUJfW6FRnZXSGZIb
	oRm5FpqCvPIKXA8vo4siICojjI3gHCEOSJtX7SuaUNPkrpLaLOdifQX0pcdFB5mIyClIGSLFBi8
	NIV+KmbqAnm6x+vyoknfIAkMI6R7jbcxeJG5Ppq9atDoK00EhJJgWujXL8ouy3nue9BwbHw==
X-Received: by 2002:a05:701a:cc44:10b0:1ae:b906:7733 with SMTP id a92af1059eb24-1b85922fd61mr1566210c88.23.1797393034707;
        Tue, 15 Dec 2026 19:50:34 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a6739sm8023430c88.6.2026.12.15.19.50.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 19:50:33 -0800 (PST)
Content-Type: multipart/mixed; boundary="------------VNx4WIXH5U3QqrQCzrIdOhjN"
Message-ID: <52db61b0-1319-46de-ba76-ca7bd41a4b6b@kernel.dk>
Date: Tue, 15 Dec 2026 20:50:32 -0700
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
Subject: Re: [PATCH liburing 0/2] Add recvmsg bundle test and man
 documentation
To: cleger@meta.com
Cc: io-uring@vger.kernel.org, jlhe0197@meta.com
References: <20261123214924.921732-1-cleger@meta.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261123214924.921732-1-cleger@meta.com>

This is a multi-part message in MIME format.
--------------VNx4WIXH5U3QqrQCzrIdOhjN
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What follows below is an LLM review of the patch.

Series:  [PATCH liburing 0/2] Add recvmsg bundle test and man
         documentation
From:    Clément Léger <cleger@meta.com>
Applied: cleanly on liburing master 26a29cecc4fe
Build:   clean, no warnings (1/2 builds on its own; 2/2 is man only)
Tests:   full suite on 7.4.0-rc6+ (for-next 6bb041dd7aee) in vng:
         same as the master baseline, 8 failed (cbpf_filter iowait
         read-mshot read-mshot-fuse ringbuf-read send-zerocopy
         timestamp vec-regbuf), napi-test timed out; no regressions.
         recvmsg-bundle.t skips (no kernel support).
Kernel:  no matching kernel series. axboe/for-next (6bb041dd7aee)
         still rejects IORING_RECVSEND_BUNDLE for IORING_OP_RECVMSG
         in io_recvmsg_prep() with -EINVAL. No kernel series from
         this author has been reviewed here, and I couldn't search
         lore (403 from this host).
Verdict: has issues. Hold it until the kernel side is merged.

The cover letter says "the kernel is gaining support" for recvmsg
bundles, but the kernel side isn't in for-next and I don't have it.
On for-next the new test skips cleanly. That is the only result I
have: 5/5 runs exit 77 (attached: results/new-test-for-next.txt).
None of the expected values in the test, and none of the behaviour
the man page describes, could be checked against a kernel.

Was the kernel series posted, and is it queued anywhere? If it is,
send me the Message-ID and I'll re-run the test on for-next plus
that series.

[PATCH 1/2] test: add recvmsg bundle test

The test is written against one particular kernel implementation.
It checks exact bids, envelope offsets, how msg_inq sizes the next
selection, that a stale msg_inq in a recycled async msghdr is
ignored, -ENOBUFS on an empty ring and -EFAULT when the envelope
overflows. If the kernel patches change during review, this test
has to change with them. It should go in together with, or after,
the kernel series, not before.

> +	if (allow_unsupported && (*cqe)->res == -EINVAL) {
> +		io_uring_cqe_seen(&ctx->ring, *cqe);
> +		return T_EXIT_SKIP;
> +	}

The test decides that the feature is missing from an -EINVAL on the
first CQE of the first sub-test (udp unsized), and main() then
returns SKIP for the whole test. On for-next this works as intended.
But if a kernel that does support the feature wrongly fails that
first request with -EINVAL, the test reports a skip instead of a
failure. A prep-time probe would avoid that: submit a bundle recvmsg
on a socket with no data and IORING_RECVSEND_POLL_FIRST, then cancel
it. That is optional, since -EINVAL is also how the recv bundle
tests detect support.

The test lays all the buffers out contiguously, in ring order, and
verify_data() walks from first_bid upwards. It therefore never
checks the case an application really has to handle: a payload that
spills into the next ring entry when that entry's buffer is not
adjacent in memory, or when the ring wraps. A kernel that got the
spill wrong in those cases would still pass. I'd like one case with
permuted buffer addresses or a wrapped ring head.

[PATCH 2/2] man/io_uring_prep_recvmsg.3: document recvmsg bundles

> +With the multishot variant, a single
> +.I struct io_uring_recvmsg_out
> +header is placed at the start of the first buffer of the bundle, and the
...
> +and the payload starts at the beginning of the first buffer.

This is not true for incremental buffer rings, and the series' own
test says so. test_incremental() expects the envelope at offset
head_used in buffer 0, and test_oneshot_inc() expects the oneshot
payload at offset SMALL_PAYLOAD. Something like "at the current
offset of the first buffer (its start, unless IOU_PBUF_RING_INC is
used)" would be accurate.

The page doesn't name a kernel version, while the other flags on
this page do ("available since 5.19"). Add one once the kernel
side is merged.

io_uring_recvmsg_out(3) isn't updated. With bundles, the
payloadlen/io_uring_recvmsg_payload_length() result covers data
that continues in the following buffers, which need not be adjacent
in memory. Passing cqe->res as buf_len to io_uring_recvmsg_validate()
is then larger than the buffer the envelope sits in. That page
should say the payload may span buffers and is only contiguous up to
the end of the first one.

-- 
Jens Axboe

--------------VNx4WIXH5U3QqrQCzrIdOhjN
Content-Type: text/plain; charset=UTF-8; name="new-test-for-next.txt"
Content-Disposition: attachment; filename="new-test-for-next.txt"
Content-Transfer-Encoding: base64

V0FSTklORzogc3RkaW4vc3Rkb3V0L3N0ZGVyciBub3QgYWNjZXNzaWJsZSB2aWEgL3Byb2Mv
c2VsZi9mZCwgZmFsbGluZyBiYWNrIHRvIGxpbWl0ZWQgcmVkaXJlY3Rpb24gKHN0ZGVyciBt
YXkgYmUgbG9zdCkuCklmIGZ1bGwgcmVkaXJlY3Rpb24gaXMgbmVlZGVkLCBydW4gdm5nIHdp
dGg6IApzY3JpcHQgLXEgLWMgJ3ZuZyAtLSA8Y29tbWFuZD4nCihvciB1c2UgdG11eC9zY3Jl
ZW4pCjcuNC4wLXJjNisKcnVuIDEgcmM9NzcKcnVuIDIgcmM9NzcKcnVuIDMgcmM9NzcKcnVu
IDQgcmM9NzcKcnVuIDUgcmM9NzcKCg==

--------------VNx4WIXH5U3QqrQCzrIdOhjN--

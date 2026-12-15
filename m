Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377529;
	b=I1PSvVtp2e2VqtUAUOjJ8NgmwpRdYUoCjKpqb7ZJ9JPTnLdlp9DXhx/FFXeASipEXaqH
	 b5O0D81WF45OgY+B7BpkPXIdOk7pxuWowLNfipJ67STcGbEzwhm2lpnc5NigYLHjkYSdi
	 MVB+Ks+eUvcdGtF+c2obEewWZfGaCSOOVUaRndlSIjIuk162mr2lqc5MHWDWqWSm5+aY0
	 zXujWB4zmd6z/sw2vCQtLeo18zVQhuuOOlhUeJVrxC6CtEgE504NEnrfEboXhXBdrVjd4
	 YCIm/aunNamsK6ZKSke9MVHjwKOgvR5EiWykBKLw4DlB+jE8rTTraeUJblw3tnv5UKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377529;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:To:Cc:References:Subject:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=uidmqZJvZVxLtWKEHgthlGb9iukzIHsX9V7qu4BVaB8=;
	b=vFwVeFySOmLGeNNwb5H+z7YO9SoUoKoWlD1Cps8hpBX1AUbQCXYt+DRoAlrewvoorY80
	 d2tAxG0Jc2iliY8g9ymSpkX8du61/V+UPdHfyHeSNKXDZGpjsagkgeZQ8oYVUSBQgfOy/
	 EKfuqVMMtblRUMQHnetvo0EnpHU9EZFbmcbJCCGqMJ+0qpGg7tBCdlyiXkh/B+c9lKOyJ
	 5iYinr/W7d9dH/Pxw/lQJVnzNbk8TtCR87M5o/M1DFHgqi97qHTHVzCqnALx53WdT9tsD
	 uqGP4O4GaJn1s1VrofU6I41TXyZyyTAxsaVtME02F6wPlh7h+5J/K30C9JIHN/mvPmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Kn++bKKu;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65160606A322
	for <io-uring@vger.kernel.org>; Tue, 15 Dec 2026 23:32:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65160606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Kn++bKKu
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38a43c0b706so2102077eec.0
        for <io-uring@vger.kernel.org>; Tue, 15 Dec 2026 15:32:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797377528; x=1797982328; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uidmqZJvZVxLtWKEHgthlGb9iukzIHsX9V7qu4BVaB8=;
        b=Kn++bKKujRm1C5caVKddANnAZ/KoEFrp/0P19BDLNyMUEbq/jk8zVX/z/FnKjoYuC3
         9IaT4Q6D1hnhrqPxfg0QiZeaw2ikKKz1Xvek1m9JOVr7tAautgdw1T+fxeg33Vc64JM3
         LU8ecCZmFDFCBQw21PYHtdQ3f/tj+0YRUjaHpSU0xLWJ6YyGg3IYWz2mpGKzyJtCaeEt
         Su+3ceKLoR9PmnnUjr7F5h8fWpnc50BqcOK+nJvD1OjV5q35cJgmlL0rjnMX7mI4VPSl
         UFhTHL+ERTjASiKfwVSi00V1ygwd/YFtEHpbV3KoFdjCZ11mvbR4kp3FtGqRKu1wmHuY
         SMIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377528; x=1797982328;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uidmqZJvZVxLtWKEHgthlGb9iukzIHsX9V7qu4BVaB8=;
        b=zrPCujro7S3vTAeFvl5VYwUJQLuAf4mbDjAiCPbejZjmN83s67BWAS9KMgICpIPWw6
         5/W1QOBcO4RWoBaEh9LNc59FAKv9Nc3OG6ocE1o+kdgVX/2xKFdr//Zg2mt51djBoVQI
         kXjg27HgE9hzHpz/PHuEFe7C+8eLU6Oo2u6moSxFfjHx1FUgCHh1GIkk8BI31tNLE2kz
         4goa0fvmyjNMlqHuUmlT9xGqI1GMnhQ38z1O3tPwqL2xZn4hdTrO8n2q2ZZ92sQmklbI
         ZfL5iIMsThVHg4+5Mh0Ui5uphH+T9fwnoO5y1DXlmeMfHdRudzjGIWbOiEJYeDFw7qEM
         7FQg==
X-Gm-Message-State: AB4q+uEdBNMpLb2a92g1p8DWC5SLyGYWwPPxQEN13WWg52F9y2zzSWwn
	kXabGEMI8VwgSykjkfvQ/IPd8YN67rlOAfUJ9yoAtkmJm+pDWwNOqdCu8V61/hh/068=
X-Gm-Gg: AZFdTZfJsW6/afvAzkBYGd+unq9Yf9Xo1zhETGb9PgKn+VzUK7T8GQZw9OL+QEmwAy+
	wkseTSNgcUGnptznTgOG19sm15hKPzrH7b436u6LU3u4NawxQJTfVlGow1e2CBhekWW/ZQ7cAsa
	ZoZ676g8evxnFspJS5OCkr4+RJ4v+SpEkj8ADBbOw9cvDZA+m0dmSwy9t0qvmX403V7I6lPadau
	3214UNCgL/0O5hdqbu0Mo4/7bvSbLP2AHLglCN6QK+HHXNg+h6C3UizDQXaImmtD8j4T4W3ZKTb
	l9vuxgoSGK3Jg8n4/+EbDuiV+OHhGj2V7mtWZSQF9bSYAk+IFAKs70RLmpCuewRl+7vVU3tx7Sx
	gHoSNmFOjpIGJd63x6JICUmUZuEzmKW6tCUos6dopiy6YGdDqoDX87T9Tb+522WlizHVkIEmzZ1
	yotg/AajxD379d4Jq7zIklNTq2a41PQzUSn5SstT9S6fAZFIjBLD6KIQgds6nho295M8GfjMz7c
	KCfMe5boTXs09ceT1Jzr1c0I74P0660ePSmqn49hd0Ib6W4drqMDiE5IW8h/WBaytHCmq+BwwlW
	+VK5E0sUzg4mPl3sXHgEAAbTpH7yu1QeRKuZC2To+ScU6pf0W6q3V5BQ6BSqvzJyXMBeGHFTTeA
	Gj4eqeEtCmXmUSEvSOxP2/8zwGucr4v4OSpA/iptcxz3o7ghm
X-Received: by 2002:a05:7300:478f:b0:386:bc40:1508 with SMTP id 5a478bee46e88-38a57668e92mr321126eec.14.1797377528352;
        Tue, 15 Dec 2026 15:32:08 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a64d9dsm7684889eec.23.2026.12.15.15.32.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 15:32:07 -0800 (PST)
Message-ID: <be04a081-d2ef-41f3-add1-0ac63097f20b@kernel.dk>
Date: Tue, 15 Dec 2026 16:32:06 -0700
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
To: dahankzter@gmail.com
Cc: io-uring@vger.kernel.org, brauner@kernel.org,
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261209-cfr-rfc-v3-1-5384314fa09b@gmail.com>
Subject: Re: [PATCH v3] io_uring: add support for copy_file_range
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261209-cfr-rfc-v3-1-5384314fa09b@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

What follows below is an LLM review of the patch.

Applied to axboe/for-next (f99d7b73ddac). io_uring/ builds clean with
W=1, checkpatch --strict is clean. Verdict: has issues - the one point
from my v2 review is unchanged (length clamp vs links), the rest of v3
looks correct.

v3 does what you asked for on the list: f_pos is not read or written
any more, and negative offsets (including -1) get -EINVAL in prep. The
two questions you answered (short copy breaks a link, audit_skip) are
as you answered them. The clamp point below only went to you in the v2
review, it was not raised on the list, so the author has not seen it.

[PATCH v3] io_uring: add support for copy_file_range

> +	sp->len = min_t(u32, READ_ONCE(sqe->len), MAX_RW_COUNT);
[ ... ]
> +	ret = vfs_copy_file_range(in, sp->off_in, out, sp->off_out, sp->len, 0);
[ ... ]
> +done:
> +	if (ret != sp->len)
> +		req_set_fail(req);

Should the comparison be against the length userspace passed, rather
than the clamped one? As it stands a request for more than
MAX_RW_COUNT that copies MAX_RW_COUNT bytes is not marked failed, and
an IOSQE_IO_LINK chain carries on after a copy that was short of
sqe->len. That is the case you described on the list as "links need
to rely on full completion to not break the chain".

Confirmed by test, same result as on v2: 3G source, sqe->len =
0xfffff000, the CQE is 0x7ffff000 and the linked nop completes with 0
instead of -ECANCELED ("3G sparse" line of each section in
cfr-test.log). Read/write and splice compare against the unclamped
length. The commit message says "(clamped)", so it is deliberate, but
it becomes ABI once merged. Keeping sqe->len in sp->len and clamping
only the argument would make it behave like the others:

	ret = vfs_copy_file_range(in, sp->off_in, out, sp->off_out,
				  min_t(u64, sp->len, MAX_RW_COUNT), 0);

Not blocking:

> The length is clamped to MAX_RW_COUNT, as the CQE result is 32 bits and
> ->copy_file_range() and ->remap_file_range() may otherwise return more
> than INT_MAX.

Only ->copy_file_range() can. vfs_copy_file_range() already clamps
len to MAX_RW_COUNT when the output file has no ->copy_file_range(),
which is the only case where ->remap_file_range() is called. The
clamp in the patch is still needed for the ->copy_file_range() case.

There is still no liburing test or man page posted for the new
opcode; the notes say they follow once this lands.

What I checked and found fine:

- Offsets: sqe->off and sqe->splice_off_in are rejected if negative
  before anything is set up, so nothing needs undoing. -1 is not a
  "use f_pos" value any more, which differs from splice with the same
  SQE layout; the commit message says so.
- Unused SQE fields: addr3, __pad2[0] and buf_index are rejected in
  prep, ioprio by io_init_req() as the opdef doesn't set .ioprio.
- Fixed input file: the rsrc node is taken under the submit lock and
  dropped via io_splice_cleanup(), as for splice/tee.
- Restart codes don't reach userspace: io_issue_sqe() fixes up
  cqe.res via io_req_fail_on_error() for IOU_COMPLETE.
- Efficiency: nothing on the submit or completion fast path changes,
  struct io_splice and the opdef structs don't grow. Always io-wq, as
  you noted on the list.
- The two commits the changelog cites (33e97a6c6080, 1e035297ffda)
  exist and say what it claims. Sign-off has a real name.

Runtime: KASAN + PROVE_LOCKING kernel in vng, tmpfs, XFS (reflink) and
btrfs. cfr-test.c is the v2 test adapted to v3: each case goes through
the syscall and through the new opcode on fresh files, with normal and
with fixed files. Results match the syscall for all non-negative
offsets (short and zero copies at EOF, len 0, wrong open modes,
O_APPEND, huge offsets, cross-fs, pipes, same-file overlap,
RLIMIT_FSIZE, bad flags and fds); -1, -2 and LLONG_MIN offsets give
-EINVAL and a broken link; f_pos of both files is unchanged after
every ring op, also when it was non-zero beforehand. New in this run:
a 768M byte copy (unaligned, so no reflink) is stopped by
IORING_OP_ASYNC_CANCEL within 50ms and completes with a short positive
count, and a ring closed with such a copy in flight exits right away.
No splats in dmesg.

Attachments: cfr-test.c (the test, links against liburing),
cfr-test.log (its output from the guest).

-- 
Jens Axboe



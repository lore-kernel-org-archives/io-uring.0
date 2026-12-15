Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797353093;
	b=DIJowKxXBbBF3eXW50SYImcjZ87lEJzdp87B08lU2UONhcLRgmuXLdOT7SIG9vKnHCgL
	 3CcJ1TQ5YgfTLlZYtTFYDgz779yrZNBKQlb3Shjic857ZuNtnqxzucCABCnDf0h5hytsw
	 7Fp0GITn6/SqT0NdfQYnhC6n6K7nIov1pDtaQGDZlqwAv5NAJs+T9yMZEdGbBhcNzOfvH
	 DbjEkk+gbX1s0+RDPBsqT61AhsW5iEEd9N8xa6C24b0Ah+HIiae6Tloq4LT3FeMSYiFsX
	 R+NVOYUVwkyF2HiXpvxINJwM3taWv3/826k3jUGe7uoNxaOBuCTsf7gU9179xFet4tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353093;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To;
	bh=lCeP0rUygXCOKb94X891TvAJ/rQlEHiUTcOYHuLIoso=;
	b=ypc3lqc4pFCyQY6k9soOCvvUeK6iCAAkFoEz/7x7NFuZXoqLcdMkRBsYKcyP01QUTahf
	 Ftpy9QO+3DXW5UB9C+VtY00IaJ7oXEWZUogM2PkXBXmo1BI7r1EPb/L7LoE90iWxMZzjJ
	 serEw0OT9q6A+0U47numk11Q5s+F6EKVC14++vvUtseIF1JRw6RfyYXihJLd8+WjJIAW1
	 rM0TrCfuFKJMJd7uM0bxN1NiOD9wrJY8jdnOn76MqqFlpnbQC0+e9ocPzPlTERa61MWXZ
	 q9RM0Sat6DOKrrSubkBzi+mhwZWmSfcZmKDBuCgy4IxVK+z4MFD9m7aoiYQOCeLT8yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Rz91dlCf;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 747FA606A31D
	for <io-uring@vger.kernel.org>; Tue, 15 Dec 2026 16:44:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 747FA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Rz91dlCf
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-864b9327831so520874a34.3
        for <io-uring@vger.kernel.org>; Tue, 15 Dec 2026 08:44:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797353091; x=1797957891; darn=vger.kernel.org;
        h=in-reply-to:from:content-language:references:cc:to:subject
         :user-agent:mime-version:date:message-id:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=lCeP0rUygXCOKb94X891TvAJ/rQlEHiUTcOYHuLIoso=;
        b=Rz91dlCf84laJm8vIb+EHmi8RKzY2Ni0cLFKGp4ecvGTa3ZHEcl1AAyQIaAcF43VXa
         otmoywAb0+CMlLBuCuCeHvG8Il6fc/KZ5Vpl5w4q8heAG4G0/qdRXqdMyn7dtRynkhIQ
         cg2o6nwJe1QKenQ4DtZ50iBKvPWR/e37x4H7/mXsnqOevxkH9QtLV/wg50po8ToqHpjD
         PpskBF0VXF7SEMXPbrbUNP87wJklQtxgfFTZWDs4ak41CojMN+lo0zSw5gOp2qX8A6NA
         hIMLNbDnooy0MUK+YRuvGAjvYFkvU6msvBnI/6OTDFujscF/uvJI9uSRZhoD8rlkigtV
         7sJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797353091; x=1797957891;
        h=in-reply-to:from:content-language:references:cc:to:subject
         :user-agent:mime-version:date:message-id:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lCeP0rUygXCOKb94X891TvAJ/rQlEHiUTcOYHuLIoso=;
        b=HwIsSY9Fr7o1tdo/22fw24YOGZy5wWedwKlfWtNdPj2CiV8Dopg3G+cGUtwc4/kub+
         Lpc/7xtAoGyjRDrIRR19RBNNrPn5ECArp3gmC1NUYlfQwxR1nPor0C6JtafRY82jTDHj
         w8Q5heEfq8CunHbYr9LKBriWLTCTnA8+xM2lg9ytwtRNhtbTP4rCby1yZzdgy+kCkmVi
         frClhs+cGcdxQIIB5VRJBTAubwBapM26PjM4Wx3uDBNHB5AHe3rP85hIWjrXQfH/EEtJ
         lu8F2MEjbQv7y2XB8YSGYRmBGx6TyIw27QCHoUT9XgOZDUJfznpEinq8oW13k10Ns8L0
         Xlcw==
X-Forwarded-Encrypted: i=1; AL+hErEqQTbonH6VxHDhigkz0hOzgnKaSbaGcaLe25IN7yLUjT7e9gR3HUmeEYOg7Xvm5yDFLTvxdhuwhw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHwcmebz7+9BrrXmz/F1+ysY6r45cV/vGizENjI4NHj37qDosVe
	Omxc5/T7OIjljslnLD927riHqh0aNCf4xx6Nqo/TIJru/8hlKvZk0rvRoviI64NMJOGotyYP6jV
	00tqrP1c=
X-Gm-Gg: AZFdTZeuYdcxZFxz0TPFVpcA+Q16HgXxnXH2WjIMXK11HflqyWX8u1d3UE/BCHxCs5o
	NH4aF3MNRK3KXKWoIrqbO2E9kt0dtD5PUUFwL3CKcKWcZNTzOurimnQOFlF1tQ+CnL7+M9LayqH
	xJ4c9TdDQ/1f2V6WljJnmcV4HhrPUe2/EbeVbH1B/KG8nCcEnD06cgo+Rc6ULdPpDdSCN3Hn9aX
	K2q+SWY9jA3wDUG4d6OfasIfz9/i+wWl0WsN63eIXtPoY/vWrEg/kFcRLM6Llu2QtQtElj53kC+
	qpXpqXW6VFvAoHtQ76nWjrqhBi+wNtFCTCJWRTUcwYBhziQx33tLXLENlPdHFJL6ix0TfzwS0dI
	iWAo0fafPoGvnMOJ/52+vXoXMgi+nYARK1IH0w/b7r8yz3M+45OKfWc0IJ+RwOaE8aemSqvzUT4
	Y9P+8cgc4YHcQ7IQVMZj8Iu1eZpI3DoPCd2oYPDZmnYta2i8nbZS3c1w/cQAXARWSRzwCTRI5tZ
	3kh6FQJxmhUNaP8enf8du2FoP8STLa7vHEivqaCV4fAxFzKd8n1YR6IXrMY+bRADXM9940IQNJJ
	Ujlig013aQamqOkx4pvR04MV/+rfAVZn6G/6Sb3/sPdtOCfZTZ/76XbluEM1Br+KDIOKHGqFOKv
	fpF1MErGHnreXeUu0Ex/NTW8QnGxTUHMIayVyfvKe1mXIs7w=
X-Received: by 2002:a05:6820:81ce:b0:71b:8345:c243 with SMTP id 006d021491bc7-71c62387329mr8419393eaf.41.1797353090973;
        Tue, 15 Dec 2026 08:44:50 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506baa1730bsm1951987fac.3.2026.12.15.08.44.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 08:44:49 -0800 (PST)
Content-Type: multipart/mixed; boundary="------------YTrdUtcDJVGTBiz0RbfVITuD"
Message-ID: <eac2ff00-e2be-46e0-8506-a630e58e077d@kernel.dk>
Date: Tue, 15 Dec 2026 09:44:48 -0700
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
Subject: Re: [PATCH] io_uring: continue bundle sends with incremental buffers
To: foresthhys@163.com
Cc: asml.silence@gmail.com, io-uring@vger.kernel.org
References: <20261215160224.4102197-1-foresthhys@163.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261215160224.4102197-1-foresthhys@163.com>

This is a multi-part message in MIME format.
--------------YTrdUtcDJVGTBiz0RbfVITuD
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

What follows below is an LLM review of the patch.

Applied to axboe/for-next (de8bc37b3b3c). io_uring/ and bzImage build
clean, no warnings. Verdict: has issues. The net.c hunk is the right
fix and is enough on its own. The kbuf.c hunk is not needed, and the
Fixes: tag names the wrong commit.

Runtime, in a vng guest, test results/*.txt attached. AF_UNIX stream
send, bundle, one 4096-byte incremental buffer, len 1024:

  for-next:               1024 bytes, one CQE without MORE (the bug)
  for-next + patch:       4096 bytes, 2 CQEs
  for-next + net.c only:  4096 bytes, 2 CQEs
  for-next, 8742f4b5a472
  reverted, no patch:     4096 bytes, 2 CQEs

Non-incremental and unbounded (len 0) sends gave the same result on
all four kernels. No lockdep or WARN output.

[PATCH] io_uring: continue bundle sends with incremental buffers

> diff --git a/io_uring/kbuf.c b/io_uring/kbuf.c
> --- a/io_uring/kbuf.c
> +++ b/io_uring/kbuf.c
> @@ -71,9 +73,24 @@ bool io_kbuf_commit(struct io_kiocb *req,
[ ... ]
> +	if (bl->flags & IOBL_BUF_RING) {
> +		/*
> +		 * Keep the selection hint in sync with the committed ring
> +		 * state; a partial incremental commit can leave it stale,
> +		 * and sel.buf_list may be dropped once the ring is unlocked.
> +		 */
> +		/* Paired with the producer's release-store of the tail. */
> +		if (bl->head == smp_load_acquire(&bl->buf_ring->tail))
> +			req->flags |= REQ_F_BL_EMPTY;
> +		else
> +			req->flags &= ~REQ_F_BL_EMPTY;
> +	}
> +	return ret;

Is this hunk needed? io_send_finish() has sel->buf_list on the locked
path. io_kbuf_is_empty() already does this same head == tail check
when the hint is set. Only io_kbuf_is_empty() reads REQ_F_BL_EMPTY.
With only the net.c hunk applied, the bug is gone (results/netonly.txt).

The comment's other case, sel->buf_list dropped after an unlocked
commit, can't reach the bundle continuation. A bundle send sets
REQ_F_MULTISHOT in prep, so io_wq_submit_work() never issues it
inline. It arms poll instead (or fails it), and the retry then has
REQ_F_POLLED set, which ends the bundle in io_send_finish() anyway.

So the hunk only adds cost. Every ring commit on every opcode (read,
recv, uring_cmd, send) does an extra acquire load of the shared tail
and a flags write. The lazy check in io_kbuf_is_empty() runs only when
the hint is set.

It also brings back raw req->flags |= / &= ~, which 33e97a6c6080
("io_uring: use io_req_{set,clear,switch}_flags()") removed from
io_uring on for-next. Dropping the hunk solves that too.

> diff --git a/io_uring/net.c b/io_uring/net.c
> --- a/io_uring/net.c
> +++ b/io_uring/net.c
> @@ -524,7 +524,8 @@ static inline bool io_send_finish(struct io_kiocb *req,
> -	if (bundle_finished || req->flags & (REQ_F_BL_EMPTY | REQ_F_POLLED))
> +	if (bundle_finished || io_kbuf_is_empty(req, sel->buf_list) ||
> +	    req->flags & REQ_F_POLLED)
>  		goto finish;

This hunk looks right. It does for sends what 493c20769696 did for
io_recv_finish(). For sends, a stale hint is only possible with
IOBL_INC: non-incremental sends commit every peeked entry at
selection, so head == tail is real.

> Fixes: ae98dbf43d75 ("io_uring/kbuf: add support for incremental buffer consumption")

Should this be:

  Fixes: 8742f4b5a472 ("io_uring/kbuf: advance head when a pickup empties the buffer ring")

Before 8742f4b5a472, a peek that stopped at max_len inside the last
buffer did not advance head, so REQ_F_BL_EMPTY stayed clear. The send
then went on. With only that head++ reverted on for-next, the
unpatched test sends all 4096 bytes
(results/base-revert-8742f4b5a472.txt). So this is a v7.4-rc1
regression, like the recv side in 493c20769696.

8742f4b5a472 is also in 6.12.y, 6.18.y and 7.3.y, so this needs to go
to stable. The fix depends on io_kbuf_is_empty() from 493c20769696.

The subject could then be io_uring/net:, since only net.c changes.

The "prepared with assistance from DeepSeek" note is below the ---
line, so it is lost when the patch is applied.
Documentation/process/coding-assistants.rst wants an Assisted-by:
trailer in the commit itself.

I attached the trimmed version as
patches/0001-io_uring-net-recheck-buffer-exhaustion-before-contin.patch.
It has only the net.c hunk, the 8742f4b5a472 Fixes: tag and a
rewritten commit message. It keeps Forest's authorship and sign-off,
plus an "[axboe: ...]" note you may want to edit. It builds clean on
for-next. Its code is what I tested as "net.c only".

This is against for-next. Since it fixes a 7.4-rc1 regression and
493c20769696 is already in io_uring-7.4 and master, it could go to
io_uring-7.4 rather than for-7.5. The trimmed patch applies cleanly
to io_uring-7.4, but I only built and tested it on for-next.

Attachments:
  patches/0001-io_uring-net-recheck-buffer-exhaustion-before-contin.patch
  test/send-bundle-inc.c, test/run.sh
  results/base.txt, results/patched.txt, results/netonly.txt,
  results/base-revert-8742f4b5a472.txt

-- 
Jens Axboe

--------------YTrdUtcDJVGTBiz0RbfVITuD
Content-Type: text/x-patch; charset=UTF-8;
 name="0001-io_uring-net-recheck-buffer-exhaustion-before-contin.patch"
Content-Disposition: attachment;
 filename*0="0001-io_uring-net-recheck-buffer-exhaustion-before-contin.pa";
 filename*1="tch"
Content-Transfer-Encoding: base64

RnJvbSAzODU0NWE0NTJlM2QwMmM3NzlkOGI3YzNhY2FmY2VmMDFkZjg5MjM5IE1vbiBTZXAg
MTcgMDA6MDA6MDAgMjAwMQpGcm9tOiBGb3Jlc3QgSHVhbmcgPGZvcmVzdGhoeXNAMTYzLmNv
bT4KRGF0ZTogVHVlLCAxNSBEZWMgMjAyNiAxNjoxNTowNyArMDAwMApTdWJqZWN0OiBbUEFU
Q0hdIGlvX3VyaW5nL25ldDogcmVjaGVjayBidWZmZXIgZXhoYXVzdGlvbiBiZWZvcmUgY29u
dGludWluZwogYnVuZGxlZCBzZW5kcwoKQSBidW5kbGUgc2VuZCB0aGF0IHN0b3BzIGF0IHNy
LT5sZW4gaW4gdGhlIG1pZGRsZSBvZiBhbiBpbmNyZW1lbnRhbApidWZmZXIgaGFzIFJFUV9G
X0JMX0VNUFRZIHNldCBieSBpb19yaW5nX2J1ZmZlcnNfcGVlaygpLCBldmVuIHRob3VnaAp0
aGUgY29tbWl0IGxlYXZlcyB0aGF0IGJ1ZmZlciBhdCB0aGUgaGVhZCBvZiB0aGUgcmluZyB3
aXRoIGJ5dGVzIGxlZnQuCmlvX3NlbmRfZmluaXNoKCkgdHJ1c3RzIHRoZSBoaW50IGFuZCBl
bmRzIHRoZSBidW5kbGUgYWZ0ZXIgdGhlIGZpcnN0CmNodW5rLCB3aXRob3V0IElPUklOR19D
UUVfRl9NT1JFLgoKVmFsaWRhdGUgdGhlIGhpbnQgYWdhaW5zdCB0aGUgY29tbWl0dGVkIGhl
YWQgd2l0aCBpb19rYnVmX2lzX2VtcHR5KCksCmFzIGlvX3JlY3ZfZmluaXNoKCkgYWxyZWFk
eSBkb2VzLgoKW2F4Ym9lOiB0cmltbWVkIHZlcnNpb24gb2YgdGhlIHBvc3RlZCBwYXRjaCwg
a2J1Zi5jIGh1bmsgZHJvcHBlZF0KCkZpeGVzOiA4NzQyZjRiNWE0NzIgKCJpb191cmluZy9r
YnVmOiBhZHZhbmNlIGhlYWQgd2hlbiBhIHBpY2t1cCBlbXB0aWVzIHRoZSBidWZmZXIgcmlu
ZyIpClNpZ25lZC1vZmYtYnk6IEZvcmVzdCBIdWFuZyA8Zm9yZXN0aGh5c0AxNjMuY29tPgot
LS0KIGlvX3VyaW5nL25ldC5jIHwgMyArKy0KIDEgZmlsZSBjaGFuZ2VkLCAyIGluc2VydGlv
bnMoKyksIDEgZGVsZXRpb24oLSkKCmRpZmYgLS1naXQgYS9pb191cmluZy9uZXQuYyBiL2lv
X3VyaW5nL25ldC5jCmluZGV4IDIwNjZhODBkZmI4Ni4uYWE2YTg0ZmZiZmMxIDEwMDY0NAot
LS0gYS9pb191cmluZy9uZXQuYworKysgYi9pb191cmluZy9uZXQuYwpAQCAtNTU4LDcgKzU1
OCw4IEBAIHN0YXRpYyBpbmxpbmUgYm9vbCBpb19zZW5kX2ZpbmlzaChzdHJ1Y3QgaW9fa2lv
Y2IgKnJlcSwKIAkgKiBEb24ndCBzdGFydCBuZXcgYnVuZGxlcyBpZiB0aGUgYnVmZmVyIGxp
c3QgaXMgZW1wdHksIG9yIGlmIHRoZQogCSAqIGN1cnJlbnQgb3BlcmF0aW9uIG5lZWRlZCB0
byBnbyB0aHJvdWdoIHBvbGxpbmcgdG8gY29tcGxldGUuCiAJICovCi0JaWYgKGJ1bmRsZV9m
aW5pc2hlZCB8fCByZXEtPmZsYWdzICYgKFJFUV9GX0JMX0VNUFRZIHwgUkVRX0ZfUE9MTEVE
KSkKKwlpZiAoYnVuZGxlX2ZpbmlzaGVkIHx8IGlvX2tidWZfaXNfZW1wdHkocmVxLCBzZWwt
PmJ1Zl9saXN0KSB8fAorCSAgICByZXEtPmZsYWdzICYgUkVRX0ZfUE9MTEVEKQogCQlnb3Rv
IGZpbmlzaDsKIAogCS8qCi0tIAoyLjU1LjAKCgo=
--------------YTrdUtcDJVGTBiz0RbfVITuD
Content-Type: text/x-csrc; charset=UTF-8; name="send-bundle-inc.c"
Content-Disposition: attachment; filename="send-bundle-inc.c"
Content-Transfer-Encoding: base64

Ly8gU1BEWC1MaWNlbnNlLUlkZW50aWZpZXI6IE1JVAovKgogKiBCdW5kbGUgc2VuZCBmcm9t
IGEgcHJvdmlkZWQgYnVmZmVyIHJpbmcsIHdpdGggYW5kIHdpdGhvdXQKICogSU9VX1BCVUZf
UklOR19JTkMuICBQcmludHMgZWFjaCBDUUUgYW5kIHRoZSB0b3RhbCBieXRlcyBzZW50Lgog
KiB1c2FnZTogc2VuZC1idW5kbGUtaW5jIDxpbmMgMHwxPiA8bmJ1ZnM+IDxidWZfc2l6ZT4g
PHNlbmRfbGVuPgogKi8KI2luY2x1ZGUgPHN0ZGlvLmg+CiNpbmNsdWRlIDxzdGRsaWIuaD4K
I2luY2x1ZGUgPHN0cmluZy5oPgojaW5jbHVkZSA8dW5pc3RkLmg+CiNpbmNsdWRlIDxzeXMv
c29ja2V0Lmg+CiNpbmNsdWRlIDxsaWJ1cmluZy5oPgoKaW50IG1haW4oaW50IGFyZ2MsIGNo
YXIgKmFyZ3ZbXSkKewoJc3RydWN0IGlvX3VyaW5nIHJpbmc7CglzdHJ1Y3QgaW9fdXJpbmdf
YnVmX3JpbmcgKmJyOwoJc3RydWN0IGlvX3VyaW5nX3NxZSAqc3FlOwoJc3RydWN0IGlvX3Vy
aW5nX2NxZSAqY3FlOwoJaW50IGluYywgbmJ1ZnMsIGJzaXplLCBzbGVuLCByZXQsIGksIGZk
c1syXSwgdG90YWwgPSAwLCBuY3FlID0gMDsKCWNoYXIgKmJ1ZnMsIHJidWZbNjU1MzZdOwoK
CWlmIChhcmdjICE9IDUpCgkJcmV0dXJuIDI7CglpbmMgPSBhdG9pKGFyZ3ZbMV0pOyBuYnVm
cyA9IGF0b2koYXJndlsyXSk7Cglic2l6ZSA9IGF0b2koYXJndlszXSk7IHNsZW4gPSBhdG9p
KGFyZ3ZbNF0pOwoKCWlmIChzb2NrZXRwYWlyKEFGX1VOSVgsIFNPQ0tfU1RSRUFNLCAwLCBm
ZHMpKQoJCXJldHVybiAxOwoJcmV0ID0gaW9fdXJpbmdfcXVldWVfaW5pdCg4LCAmcmluZywg
SU9SSU5HX1NFVFVQX1NJTkdMRV9JU1NVRVIgfAoJCQkJICBJT1JJTkdfU0VUVVBfREVGRVJf
VEFTS1JVTik7CglpZiAocmV0KQoJCXJldHVybiAxOwoJYnIgPSBpb191cmluZ19zZXR1cF9i
dWZfcmluZygmcmluZywgOCwgMSwgaW5jID8gSU9VX1BCVUZfUklOR19JTkMgOiAwLCAmcmV0
KTsKCWlmICghYnIpIHsKCQlmcHJpbnRmKHN0ZGVyciwgImJ1ZiByaW5nOiAlZFxuIiwgcmV0
KTsKCQlyZXR1cm4gMTsKCX0KCWJ1ZnMgPSBtYWxsb2MobmJ1ZnMgKiBic2l6ZSk7CgltZW1z
ZXQoYnVmcywgJ3gnLCBuYnVmcyAqIGJzaXplKTsKCWZvciAoaSA9IDA7IGkgPCBuYnVmczsg
aSsrKQoJCWlvX3VyaW5nX2J1Zl9yaW5nX2FkZChiciwgYnVmcyArIGkgKiBic2l6ZSwgYnNp
emUsIGksCgkJCQkgICAgICBpb191cmluZ19idWZfcmluZ19tYXNrKDgpLCBpKTsKCWlvX3Vy
aW5nX2J1Zl9yaW5nX2FkdmFuY2UoYnIsIG5idWZzKTsKCglzcWUgPSBpb191cmluZ19nZXRf
c3FlKCZyaW5nKTsKCWlvX3VyaW5nX3ByZXBfc2VuZChzcWUsIGZkc1swXSwgTlVMTCwgc2xl
biwgMCk7CglzcWUtPmZsYWdzIHw9IElPU1FFX0JVRkZFUl9TRUxFQ1Q7CglzcWUtPmJ1Zl9n
cm91cCA9IDE7CglzcWUtPmlvcHJpbyA9IElPUklOR19SRUNWU0VORF9CVU5ETEU7Cglpb191
cmluZ19zdWJtaXQoJnJpbmcpOwoKCWZvciAoOzspIHsKCQlyZXQgPSBpb191cmluZ193YWl0
X2NxZSgmcmluZywgJmNxZSk7CgkJaWYgKHJldCkKCQkJcmV0dXJuIDE7CgkJcHJpbnRmKCJj
cWUgJWQ6IHJlcz0lZCBtb3JlPSVkIGJ1Zl9tb3JlPSVkIGJpZD0lZFxuIiwgbmNxZSsrLAoJ
CSAgICAgICBjcWUtPnJlcywgISEoY3FlLT5mbGFncyAmIElPUklOR19DUUVfRl9NT1JFKSwK
CQkgICAgICAgISEoY3FlLT5mbGFncyAmIElPUklOR19DUUVfRl9CVUZfTU9SRSksCgkJICAg
ICAgIGNxZS0+ZmxhZ3MgPj4gSU9SSU5HX0NRRV9CVUZGRVJfU0hJRlQpOwoJCWlmIChjcWUt
PnJlcyA+IDApCgkJCXRvdGFsICs9IGNxZS0+cmVzOwoJCWlmICghKGNxZS0+ZmxhZ3MgJiBJ
T1JJTkdfQ1FFX0ZfTU9SRSkpIHsKCQkJaW9fdXJpbmdfY3FlX3NlZW4oJnJpbmcsIGNxZSk7
CgkJCWJyZWFrOwoJCX0KCQlpb191cmluZ19jcWVfc2VlbigmcmluZywgY3FlKTsKCX0KCXJl
dCA9IHJlY3YoZmRzWzFdLCByYnVmLCBzaXplb2YocmJ1ZiksIE1TR19ET05UV0FJVCk7Cglw
cmludGYoImluYz0lZCBuYnVmcz0lZCBic2l6ZT0lZCBsZW49JWQ6IHNlbnQgJWQgYnl0ZXMg
aW4gJWQgY3FlcywgcGVlciByZWFkICVkXG4iLAoJICAgICAgIGluYywgbmJ1ZnMsIGJzaXpl
LCBzbGVuLCB0b3RhbCwgbmNxZSwgcmV0KTsKCXJldHVybiAwOwp9Cgo=
--------------YTrdUtcDJVGTBiz0RbfVITuD
Content-Type: application/x-sh; name="run.sh"
Content-Disposition: attachment; filename="run.sh"
Content-Transfer-Encoding: 7bit

#!/bin/sh
# usage: run.sh <label>; runs inside the vng guest
T=/claude/home/axboeag1/rounds/20261215-091002-review/test/send-bundle-inc
O=/claude/home/axboeag1/rounds/20261215-091002-review/results/$1.txt
{
	uname -r
	$T 1 1 4096 1024
	$T 1 2 4096 1024
	$T 1 1 4096 0
	$T 0 4 1024 1024
	$T 0 4 1024 0
	dmesg | grep -iE "warn|bug|lockdep|circular" || echo "dmesg: clean"
} > $O 2>&1
--------------YTrdUtcDJVGTBiz0RbfVITuD
Content-Type: text/plain; charset=UTF-8; name="base.txt"
Content-Disposition: attachment; filename="base.txt"
Content-Transfer-Encoding: base64

Ny40LjAtcmM2KwpjcWUgMDogcmVzPTEwMjQgbW9yZT0wIGJ1Zl9tb3JlPTEgYmlkPTAKaW5j
PTEgbmJ1ZnM9MSBic2l6ZT00MDk2IGxlbj0xMDI0OiBzZW50IDEwMjQgYnl0ZXMgaW4gMSBj
cWVzLCBwZWVyIHJlYWQgMTAyNApjcWUgMDogcmVzPTEwMjQgbW9yZT0xIGJ1Zl9tb3JlPTEg
YmlkPTAKY3FlIDE6IHJlcz03MTY4IG1vcmU9MCBidWZfbW9yZT0wIGJpZD0wCmluYz0xIG5i
dWZzPTIgYnNpemU9NDA5NiBsZW49MTAyNDogc2VudCA4MTkyIGJ5dGVzIGluIDIgY3Flcywg
cGVlciByZWFkIDgxOTIKY3FlIDA6IHJlcz00MDk2IG1vcmU9MCBidWZfbW9yZT0wIGJpZD0w
CmluYz0xIG5idWZzPTEgYnNpemU9NDA5NiBsZW49MDogc2VudCA0MDk2IGJ5dGVzIGluIDEg
Y3FlcywgcGVlciByZWFkIDQwOTYKY3FlIDA6IHJlcz0xMDI0IG1vcmU9MSBidWZfbW9yZT0w
IGJpZD0wCmNxZSAxOiByZXM9MzA3MiBtb3JlPTAgYnVmX21vcmU9MCBiaWQ9MQppbmM9MCBu
YnVmcz00IGJzaXplPTEwMjQgbGVuPTEwMjQ6IHNlbnQgNDA5NiBieXRlcyBpbiAyIGNxZXMs
IHBlZXIgcmVhZCA0MDk2CmNxZSAwOiByZXM9NDA5NiBtb3JlPTAgYnVmX21vcmU9MCBiaWQ9
MAppbmM9MCBuYnVmcz00IGJzaXplPTEwMjQgbGVuPTA6IHNlbnQgNDA5NiBieXRlcyBpbiAx
IGNxZXMsIHBlZXIgcmVhZCA0MDk2ClsgICAgMC4wOTY4NzBdIHJjdTogCVJDVSBsb2NrZGVw
IGNoZWNraW5nIGlzIGVuYWJsZWQuClsgICAgMC4xMDU0NzBdIC4uLiBNQVhfTE9DS0RFUF9T
VUJDTEFTU0VTOiAgOApbICAgIDAuMTA1NDcxXSAuLi4gTUFYX0xPQ0tERVBfS0VZUzogICAg
ICAgIDgxOTIKWyAgICAwLjEwNTQ3M10gLi4uIE1BWF9MT0NLREVQX0VOVFJJRVM6ICAgICAz
Mjc2OApbICAgIDAuMTA1NDczXSAuLi4gTUFYX0xPQ0tERVBfQ0hBSU5TOiAgICAgIDY1NTM2
ClsgICAgMC4xNTU3MzRdIFBDSTogVXNpbmcgaG9zdCBicmlkZ2Ugd2luZG93cyBmcm9tIEFD
UEk7IGlmIG5lY2Vzc2FyeSwgdXNlICJwY2k9bm9jcnMiIGFuZCByZXBvcnQgYSBidWcKCg==

--------------YTrdUtcDJVGTBiz0RbfVITuD
Content-Type: text/plain; charset=UTF-8; name="patched.txt"
Content-Disposition: attachment; filename="patched.txt"
Content-Transfer-Encoding: base64

Ny40LjAtcmM2KwpjcWUgMDogcmVzPTEwMjQgbW9yZT0xIGJ1Zl9tb3JlPTEgYmlkPTAKY3Fl
IDE6IHJlcz0zMDcyIG1vcmU9MCBidWZfbW9yZT0wIGJpZD0wCmluYz0xIG5idWZzPTEgYnNp
emU9NDA5NiBsZW49MTAyNDogc2VudCA0MDk2IGJ5dGVzIGluIDIgY3FlcywgcGVlciByZWFk
IDQwOTYKY3FlIDA6IHJlcz0xMDI0IG1vcmU9MSBidWZfbW9yZT0xIGJpZD0wCmNxZSAxOiBy
ZXM9NzE2OCBtb3JlPTAgYnVmX21vcmU9MCBiaWQ9MAppbmM9MSBuYnVmcz0yIGJzaXplPTQw
OTYgbGVuPTEwMjQ6IHNlbnQgODE5MiBieXRlcyBpbiAyIGNxZXMsIHBlZXIgcmVhZCA4MTky
CmNxZSAwOiByZXM9NDA5NiBtb3JlPTAgYnVmX21vcmU9MCBiaWQ9MAppbmM9MSBuYnVmcz0x
IGJzaXplPTQwOTYgbGVuPTA6IHNlbnQgNDA5NiBieXRlcyBpbiAxIGNxZXMsIHBlZXIgcmVh
ZCA0MDk2CmNxZSAwOiByZXM9MTAyNCBtb3JlPTEgYnVmX21vcmU9MCBiaWQ9MApjcWUgMTog
cmVzPTMwNzIgbW9yZT0wIGJ1Zl9tb3JlPTAgYmlkPTEKaW5jPTAgbmJ1ZnM9NCBic2l6ZT0x
MDI0IGxlbj0xMDI0OiBzZW50IDQwOTYgYnl0ZXMgaW4gMiBjcWVzLCBwZWVyIHJlYWQgNDA5
NgpjcWUgMDogcmVzPTQwOTYgbW9yZT0wIGJ1Zl9tb3JlPTAgYmlkPTAKaW5jPTAgbmJ1ZnM9
NCBic2l6ZT0xMDI0IGxlbj0wOiBzZW50IDQwOTYgYnl0ZXMgaW4gMSBjcWVzLCBwZWVyIHJl
YWQgNDA5NgpbICAgIDAuMDk1OTUwXSByY3U6IAlSQ1UgbG9ja2RlcCBjaGVja2luZyBpcyBl
bmFibGVkLgpbICAgIDAuMTA0NDAzXSAuLi4gTUFYX0xPQ0tERVBfU1VCQ0xBU1NFUzogIDgK
WyAgICAwLjEwNDQwNV0gLi4uIE1BWF9MT0NLREVQX0tFWVM6ICAgICAgICA4MTkyClsgICAg
MC4xMDQ0MDZdIC4uLiBNQVhfTE9DS0RFUF9FTlRSSUVTOiAgICAgMzI3NjgKWyAgICAwLjEw
NDQwN10gLi4uIE1BWF9MT0NLREVQX0NIQUlOUzogICAgICA2NTUzNgpbICAgIDAuMTU0Nzkx
XSBQQ0k6IFVzaW5nIGhvc3QgYnJpZGdlIHdpbmRvd3MgZnJvbSBBQ1BJOyBpZiBuZWNlc3Nh
cnksIHVzZSAicGNpPW5vY3JzIiBhbmQgcmVwb3J0IGEgYnVnCgo=
--------------YTrdUtcDJVGTBiz0RbfVITuD
Content-Type: text/plain; charset=UTF-8; name="netonly.txt"
Content-Disposition: attachment; filename="netonly.txt"
Content-Transfer-Encoding: base64

Ny40LjAtcmM2KwpjcWUgMDogcmVzPTEwMjQgbW9yZT0xIGJ1Zl9tb3JlPTEgYmlkPTAKY3Fl
IDE6IHJlcz0zMDcyIG1vcmU9MCBidWZfbW9yZT0wIGJpZD0wCmluYz0xIG5idWZzPTEgYnNp
emU9NDA5NiBsZW49MTAyNDogc2VudCA0MDk2IGJ5dGVzIGluIDIgY3FlcywgcGVlciByZWFk
IDQwOTYKY3FlIDA6IHJlcz0xMDI0IG1vcmU9MSBidWZfbW9yZT0xIGJpZD0wCmNxZSAxOiBy
ZXM9NzE2OCBtb3JlPTAgYnVmX21vcmU9MCBiaWQ9MAppbmM9MSBuYnVmcz0yIGJzaXplPTQw
OTYgbGVuPTEwMjQ6IHNlbnQgODE5MiBieXRlcyBpbiAyIGNxZXMsIHBlZXIgcmVhZCA4MTky
CmNxZSAwOiByZXM9NDA5NiBtb3JlPTAgYnVmX21vcmU9MCBiaWQ9MAppbmM9MSBuYnVmcz0x
IGJzaXplPTQwOTYgbGVuPTA6IHNlbnQgNDA5NiBieXRlcyBpbiAxIGNxZXMsIHBlZXIgcmVh
ZCA0MDk2CmNxZSAwOiByZXM9MTAyNCBtb3JlPTEgYnVmX21vcmU9MCBiaWQ9MApjcWUgMTog
cmVzPTMwNzIgbW9yZT0wIGJ1Zl9tb3JlPTAgYmlkPTEKaW5jPTAgbmJ1ZnM9NCBic2l6ZT0x
MDI0IGxlbj0xMDI0OiBzZW50IDQwOTYgYnl0ZXMgaW4gMiBjcWVzLCBwZWVyIHJlYWQgNDA5
NgpjcWUgMDogcmVzPTQwOTYgbW9yZT0wIGJ1Zl9tb3JlPTAgYmlkPTAKaW5jPTAgbmJ1ZnM9
NCBic2l6ZT0xMDI0IGxlbj0wOiBzZW50IDQwOTYgYnl0ZXMgaW4gMSBjcWVzLCBwZWVyIHJl
YWQgNDA5NgpbICAgIDAuMDk1OTk4XSByY3U6IAlSQ1UgbG9ja2RlcCBjaGVja2luZyBpcyBl
bmFibGVkLgpbICAgIDAuMTA0NDk2XSAuLi4gTUFYX0xPQ0tERVBfU1VCQ0xBU1NFUzogIDgK
WyAgICAwLjEwNDQ5N10gLi4uIE1BWF9MT0NLREVQX0tFWVM6ICAgICAgICA4MTkyClsgICAg
MC4xMDQ0OTldIC4uLiBNQVhfTE9DS0RFUF9FTlRSSUVTOiAgICAgMzI3NjgKWyAgICAwLjEw
NDQ5OV0gLi4uIE1BWF9MT0NLREVQX0NIQUlOUzogICAgICA2NTUzNgpbICAgIDAuMTQ4MzE2
XSBQQ0k6IFVzaW5nIGhvc3QgYnJpZGdlIHdpbmRvd3MgZnJvbSBBQ1BJOyBpZiBuZWNlc3Nh
cnksIHVzZSAicGNpPW5vY3JzIiBhbmQgcmVwb3J0IGEgYnVnCgo=
--------------YTrdUtcDJVGTBiz0RbfVITuD
Content-Type: text/plain; charset=UTF-8; name="base-revert-8742f4b5a472.txt"
Content-Disposition: attachment; filename="base-revert-8742f4b5a472.txt"
Content-Transfer-Encoding: base64

Ny40LjAtcmM2KwpjcWUgMDogcmVzPTEwMjQgbW9yZT0xIGJ1Zl9tb3JlPTEgYmlkPTAKY3Fl
IDE6IHJlcz0zMDcyIG1vcmU9MCBidWZfbW9yZT0wIGJpZD0wCmluYz0xIG5idWZzPTEgYnNp
emU9NDA5NiBsZW49MTAyNDogc2VudCA0MDk2IGJ5dGVzIGluIDIgY3FlcywgcGVlciByZWFk
IDQwOTYKY3FlIDA6IHJlcz0xMDI0IG1vcmU9MSBidWZfbW9yZT0xIGJpZD0wCmNxZSAxOiBy
ZXM9NzE2OCBtb3JlPTAgYnVmX21vcmU9MCBiaWQ9MAppbmM9MSBuYnVmcz0yIGJzaXplPTQw
OTYgbGVuPTEwMjQ6IHNlbnQgODE5MiBieXRlcyBpbiAyIGNxZXMsIHBlZXIgcmVhZCA4MTky
CmNxZSAwOiByZXM9NDA5NiBtb3JlPTAgYnVmX21vcmU9MCBiaWQ9MAppbmM9MSBuYnVmcz0x
IGJzaXplPTQwOTYgbGVuPTA6IHNlbnQgNDA5NiBieXRlcyBpbiAxIGNxZXMsIHBlZXIgcmVh
ZCA0MDk2CmNxZSAwOiByZXM9MTAyNCBtb3JlPTEgYnVmX21vcmU9MCBiaWQ9MApjcWUgMTog
cmVzPTMwNzIgbW9yZT0wIGJ1Zl9tb3JlPTAgYmlkPTEKaW5jPTAgbmJ1ZnM9NCBic2l6ZT0x
MDI0IGxlbj0xMDI0OiBzZW50IDQwOTYgYnl0ZXMgaW4gMiBjcWVzLCBwZWVyIHJlYWQgNDA5
NgpjcWUgMDogcmVzPTQwOTYgbW9yZT0wIGJ1Zl9tb3JlPTAgYmlkPTAKaW5jPTAgbmJ1ZnM9
NCBic2l6ZT0xMDI0IGxlbj0wOiBzZW50IDQwOTYgYnl0ZXMgaW4gMSBjcWVzLCBwZWVyIHJl
YWQgNDA5NgpbICAgIDAuMDk2MTYyXSByY3U6IAlSQ1UgbG9ja2RlcCBjaGVja2luZyBpcyBl
bmFibGVkLgpbICAgIDAuMTA0NjIyXSAuLi4gTUFYX0xPQ0tERVBfU1VCQ0xBU1NFUzogIDgK
WyAgICAwLjEwNDYyM10gLi4uIE1BWF9MT0NLREVQX0tFWVM6ICAgICAgICA4MTkyClsgICAg
MC4xMDQ2MjVdIC4uLiBNQVhfTE9DS0RFUF9FTlRSSUVTOiAgICAgMzI3NjgKWyAgICAwLjEw
NDYyNV0gLi4uIE1BWF9MT0NLREVQX0NIQUlOUzogICAgICA2NTUzNgpbICAgIDAuMjUyNjE5
XSBQQ0k6IFVzaW5nIGhvc3QgYnJpZGdlIHdpbmRvd3MgZnJvbSBBQ1BJOyBpZiBuZWNlc3Nh
cnksIHVzZSAicGNpPW5vY3JzIiBhbmQgcmVwb3J0IGEgYnVnCgo=

--------------YTrdUtcDJVGTBiz0RbfVITuD--

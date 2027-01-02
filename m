Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798859758;
	b=2ezu8VqqQvpWRHaLo7LAgzjnYc10I7JW8QUEnNam2gpOj4K5RCNPZI/ayawKRyT98nXk
	 du1TAvCLtXMp4H/5LzwiJ6VSNJk1eZkmFjl+X4DC5vVER4qDbZWKYDTxrmzbJZ7D0dOEp
	 yIbsTFUGUuolhfJIf/E6m0qoWqhB6aDOF1DCySw2oU9C2rgovtj9JvBTzmA1qnzK3ZaVE
	 F2vjqcp5mc7mImoualmIO6fZ/S236+gv58IdKnLu0jfcWrseyWlPA4P85p44tmxzMkhh9
	 uBU9Nl9VcIP+LR+CkKMhDL7M6ZUFqtzgEy3Zxy7K/xgVeBW2SrYUL+RSGKWMxkkj1wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798859758;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:X-Flectar-Submission-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Date:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=01DSWgFy4onl1bwNtOOFmWFZiQLo7FyYLhdi4ZEUk48=;
	b=Ev02wb4OJRQz9idYwGo3J24AstAaPnOdUkGk1NuenwbzaIWhSJTJnOE5EtfQuwYQ/guQ
	 a76tHaYcIJXLb/O714vnZCEQ52H5p320aAm+De45VuJSxz5NQNfEmP9iN2pkSzZ6GfjRy
	 eiG3jTb6pHxqShTavCw8MeOG5daYyMf4ygG2qJs8EYBanVlusmbXIrxBK0bAL1yqxmUQG
	 7VjCMNyoXVRkh+DVnkWx0Wh7p+/zuXZB0PFrUqaXw1EEymjgkhHBVQr9sX8bv6NLu7Cr2
	 VMi/VQ73Mv1qb148g8VeaAwCkm+c43m1UNEZ5s0puy1IyxqoLcCi/BTTzM3l0nvk8fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="Z9/cshIN";
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 377F7606A31F
	for <io-uring@vger.kernel.org>; Sat,  2 Jan 2027 03:15:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 377F7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Z9/cshIN
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38ab8092b33so13702454eec.1
        for <io-uring@vger.kernel.org>; Fri, 01 Jan 2027 19:15:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798859756; x=1799464556; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:references
         :in-reply-to:cc:to:subject:from:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=01DSWgFy4onl1bwNtOOFmWFZiQLo7FyYLhdi4ZEUk48=;
        b=Z9/cshINa9SjGQ/tETHbMQKGMnMRHesuykiNGJwwZrfY9seTQlmcyruZD2SQXh/Jz+
         tinx8pE7jTt8ZSq8R66TlSf0wlXD27ywTkcSY6OSNPQiGkdWis4LOcttdjhwULnp6Bow
         Fdj5A4IhVq0omNFyMLMWVcendjIfSK3yZx7wI80sU9/dZG9Air/y/wbF2PibJ8nrlUyH
         IBUI77NbY0cTj+EQjDKBVjho66o75YWPqMUeAx1sZf1S3y0HKfqYkFjNYJMVumf2wDxD
         OURGoinVDp2runcJbBxHuaCzfk1trgeJTXKzJnd6aFT6ZZftZDAL+ZYfk4PzT6IefmIW
         Qu8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798859756; x=1799464556;
        h=content-transfer-encoding:content-type:mime-version:date:references
         :in-reply-to:cc:to:subject:from:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=01DSWgFy4onl1bwNtOOFmWFZiQLo7FyYLhdi4ZEUk48=;
        b=NORvevD8L6hHIBWm4Gtlxx7VOq+W9lB/gPUcX7mTl81xAUvf4eMr1nENXchO5p1Vt9
         MY7tfceRSpdjtjfqEKzKhM3iPUFFWddkxUpjz1T8Hp8gI8F5XuS1Gty2Ssc4aMMZ5QeH
         IB70s+xol7DImNc0LNj0ELS/iZjHCFNezKHzDgStxyAImM1VMF01UPL3FEYQwLGvpwH/
         xaUb/+CeUGppgc3JyjrhQjKue/o+kIH33iLq4JFV9MPm3A6LntFfzZ/YRve4BWv3HrPP
         N8LaplaUwaBHXSshaAwm/mRcmVA5I8t5HeXvsv/pPfg2t5gIAY8gSRZXjtG6uF5rBEhB
         o6Qw==
X-Forwarded-Encrypted: i=1; AL+hErHVsBDFBjM3VDqc1CLb76kZ5n+wNMescirtxOjvjIdbGasvt3C48Y+u7yr+GzC+IjQUSJmmygSoEg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFMTrV19XlesZGIH7ktKP1L5pWPUjCRgRc64KnycWpCWZ4sEB6b
	B0hdV5ezn6DFmSgDPAQm9ntreK+O9Nc2I2wN8i9/wZ/UhsMIognMm7wGB4vTA5JxmCE=
X-Gm-Gg: AZFdTZdr3pws929HNilJAzD1kcTtik+PyimXhaFh0nUc5LRVrz750TfFz5wGz0PFi2M
	KNl46bUmSqShHdrFoDVWSh3WTt5rCYCBteYy33NevBQkfw0G77HhBGsLI48yN6irW6sLN5BuPFf
	ftKBf1GS5A2LX+fhC5ub8fNUrd9SzIP2ISz/0TLep9yecCWHUriSeRb5EvCUfaJVaQ2O5lE7Sbd
	i5cQyfe8HhhRMztdqknxSG3CR1xXI5wP0NvfE+CYYROiuIyTH8yhjMYPqNAO+Rrq3BOJq7H5qtz
	c7vpy9IN+QY2rtg06JH3WaqulovGUAanObvDtV0wAkLtIR3wVJB5W6tyin3B856tvE+pAxCQStw
	78kkz/wpd19FggL2uCPeAcxe6QUFhZopIeYXZSjzrUsHf0kbKrlwvzWXoBQ1i1sbuMM9Z08dyBk
	ZCfHVGvulEwNHR004j5NLS6wXiSw6M3iKPDyX1SPJoMxGp6P2h3V+fWEHPcTOhcZRztIpBGij6t
	zsLhnHX19DBqzgcyi44xic0L0uSOb2AXGfJEYkOnzof0QnhRtamAfKEnQw+enzyS7yA3GKw+B9p
	qspdWY83rR3zoBt4AaTdIiJ8p2UeNHXFtO4kIOuW9Wn8cWBjECGWeOazRVXnLGdLh/K30rnXCVB
	eYQ5DQDwSWWPjWE44WSVE0SMiuFeJVfK7JGrkHqL+Pd9zz3y1o+e2GNzXSikjnoES6WLY
X-Received: by 2002:a05:7300:d70b:b0:38a:a854:b707 with SMTP id 5a478bee46e88-38b2787b7edmr48712857eec.9.1798859756248;
        Fri, 01 Jan 2027 19:15:56 -0800 (PST)
Received: from flectar.local ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1d542840sm84083250eec.20.2027.01.01.19.15.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 19:15:55 -0800 (PST)
Message-ID: <45q9ffny1zrn6ftkxqidv77kmb@kernel.dk>
X-Flectar-Submission-ID: 45q9ffny1zrn6ftkxqidv77kmb@kernel.dk
From: <axboe@kernel.dk>
Subject: =?us-ascii?Q?Re:_[BUG]_io=5Furing/mock=5Ffile:_kernel_BUG_and_h?=
	=?us-ascii?Q?ard-IRQ_NULL_pointer_dereference_on_sync_read/write_with_r?=
	=?us-ascii?Q?w=5Fdelay=5Fns_>_0?=
To: "dangyuyan" <dangyuyan0427@gmail.com>
Cc: "Pavel Begunkov" <asml.silence@gmail.com>, 
	<io-uring@vger.kernel.org>, <linux-kernel@vger.kernel.org>
In-Reply-To: <20270101030125.77-1-dangyuyan0427@gmail.com>
References: <20270101030125.77-1-dangyuyan0427@gmail.com>
Date: Sat, 2 Jan 2027 03:15:55 +0000
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"; format="flowed"; delsp="no"
Content-Transfer-Encoding: 7bit

On Thu, Dec 31, 2026 at 8:01 PM, dangyuyan <dangyuyan0427@gmail.com> 
wrote:
> From: Yuyan Dang <dangyuyan0427@gmail.com>
>
> Hi io_uring maintainers,
>
> While fuzzing /dev/io_uring_mock on Linux 7.3.10, I found a 
> deterministic
> crash (kernel BUG in new_sync_read()/new_sync_write() followed by a 
> hard-IRQ
> NULL function pointer jump / stack UAF in io_mock_rw_timer_expired()) 
> when
> performing synchronous read() or write() on a mock file created with
> rw_delay_ns > 0.
>
> Root Cause
> ==========
> In io_uring/mock_file.c, io_mock_read_iter() and io_mock_write_iter() 
> call
> io_mock_delay_rw(iocb, len) whenever mf->rw_delay_ns != 0 without 
> checking
> is_sync_kiocb(iocb):
>
>     static ssize_t io_mock_read_iter(struct kiocb *iocb, struct 
> iov_iter *to)
>     {
>         ...
>         nr_zeroed = iov_iter_zero(len, to);
>         if (!mf->rw_delay_ns || nr_zeroed != len)
>             return nr_zeroed;
>
>         return io_mock_delay_rw(iocb, len);
>     }
>
>     static ssize_t io_mock_write_iter(struct kiocb *iocb, struct 
> iov_iter *from)
>     {
>         ...
>         if (!mf->rw_delay_ns) {
>             iov_iter_advance(from, len);
>             return len;
>         }
>
>         return io_mock_delay_rw(iocb, len);
>     }
>
> When userspace invokes synchronous 
> read()/write()/pread64()/pwrite64() on
> the mock fd:
> 1. new_sync_read() / new_sync_write() allocates `struct kiocb` on the 
> kernel
>    stack with `ki_complete == NULL` (is_sync_kiocb(iocb) == true).
> 2. io_mock_delay_rw() stores that on-stack `iocb` pointer into 
> `mio->iocb`,
>    arms an hrtimer (`io_mock_rw_timer_expired`), and returns 
> `-EIOCBQUEUED`.
> 3. new_sync_read() / new_sync_write() immediately hits
>    `BUG_ON(ret == -EIOCBQUEUED)` at fs/read_write.c:496 (or :598).
> 4. Once `rw_delay_ns` expires in hard IRQ (`hrtimer_interrupt`),
>    io_mock_rw_timer_expired() writes to the on-stack `iocb->private` 
> and
>    invokes `iocb->ki_complete(iocb, mio->res)`, jumping to `RIP: 0x0`
>    (`Kernel panic - not syncing: Fatal exception in interrupt`).

Do you want to send a fix for this? I'm almost tempted to yank the mock
file testing out of the tree, it never really gained any traction for
test purposes, not even in liburing.

-- 
Jens Axboe

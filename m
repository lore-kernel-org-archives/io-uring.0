Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510626;
	b=lNES0NJ5Y+d3i8pBQYgoQfcF2BJw03XN/szhWoTa0wnUCWYjvrLFT4yL1hkBcYBqLBqY
	 F4mP8lZHsA9Q0bdY7ThT1NQ7oLd9cCEMA0P43yRJ41CZSCT5XdI30ocLR9BJA4gkEDP++
	 d0slmcUknmFDdK0Y2+LlxCLuXiwcBrYN02U36xn3p1lj0GM9hyRoxYLXpX1xLPV8LHO4E
	 k5r9o8R6VbET+fzTIfZ1klR9nFsbxL/bXWZuezvyGQGR6jF3rQKtaA5kAUui92S6IaMRI
	 psNTeMC5gahm0HO2nwC+k9d3Fp0f96wKDFEh3WQWO08evXJrKe4QK2ex5B/aVi2sKRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510626;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=1ksKhmhov4sBFAaDYQiNrIAvJw9VTUJ1jZ+7a03GwjI=;
	b=pP71x5g8HT8vq1ezeZfycghhWbAtVf48XmB9Qg9Fl3Q6ifUPE4P4iIqT4SZn0bhZ38xB
	 X40Esgx7uq9v8pBb6fEhXx/27cx0Y0zIaFP8WhplelaeDJJInDYK0sdzINEJexXm5lD5c
	 lJHSI1pA4nWihU97ibnIpNpcsExLV8eXssNIENdYoVLDRDjGINMui5xUYFey6wjtOJFGv
	 ejJqOVk4s0wwwd6fN4dhyO2hJz35xwLek3TNamBvLIGmYGrfDdMEhUdTrqU6LBdsmKJtb
	 uHJ128HQQYVNO2ehwWvCHCxAQAT9oNmN0zmVoUJp32d1X+p1QLvZY34DrlYdwds4qrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=RKOATlxm;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6694E606A31D
	for <io-uring@vger.kernel.org>; Thu, 17 Dec 2026 12:30:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6694E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=RKOATlxm
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-3282db206d3so1759539eec.0
        for <io-uring@vger.kernel.org>; Thu, 17 Dec 2026 04:30:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797510625; x=1798115425; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1ksKhmhov4sBFAaDYQiNrIAvJw9VTUJ1jZ+7a03GwjI=;
        b=RKOATlxmvMmXYgzyiw5vSksq3gsPBq4XUMZW6jD2oqsL5hgUBIMfR+XxA3mpEjYFlS
         gOFMmuyRyFNKp6ofMDl5LtEcrdUUAmRI9dnmQit0/InW83rdp+j4EP2jRc/8GO3ywG5O
         djpEyoqmBD9LdP6uUPKdIeverzT3qFW1vWPUQZkZcMsxBDXNkzZ6wiwtrEfYsFWUQFny
         TQUzKOmVFS3NEqiMfugEjB5y3tcYFtbEpNIGsxA0ViybiupVIJwPic1YCNkP8KqhVYcA
         IQqmWr2QMC04yhkU8t3X5eh6zRmMMrsyrDL1Yd5ibKpLKvEmCCbpw4w+l38swpb9t4Go
         aX+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797510625; x=1798115425;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1ksKhmhov4sBFAaDYQiNrIAvJw9VTUJ1jZ+7a03GwjI=;
        b=0FewdfY8extWuMm90FDuRef3RhAoP8tMBVv2EhmUnuqcUvVlz4du/u3QRmgqf2Ab0K
         PlQhRHmvAw3wv/my1slr9c/mpGxU1sfzbNOYZ36rAKs47s74ACOhSfyYxKZzP96sCo+C
         jXpSYmoceu9nJiLOjSXv09IqWQD3Yf1AxE55GydSwpIVln9JQt129Xr/EEsgm98HoHPL
         XQOQ23g/TOvfyzNzvCoOYcQBZC8+Y2xHy5S22ZvbxXkLO2vDwb/CzjR/wit1s0fp3mcL
         cqGu1rB4kKEvpHXyHYPK/oQSaLlxoQZxXAryteJA1mmmK70bCmHqFBV7IGkLOYvLqPhB
         XNFQ==
X-Gm-Message-State: AB4q+uEsSwBeB35gKVyNaASVeII9YpQQjboqcupsZdfPSUz4p9wrku1J
	QiIyua68413PkJWxrd6Ib85NYcZRfVkV8ym9jhcWsHHzNKjopC+bTQ+bvS8LNPHbLRs=
X-Gm-Gg: AZFdTZdx/VHwqFCvLwkHjwNN62Hv3eJgn6wMM6xfYZb46Kyy1idiiiU19CrMopd4y4c
	JPRFKOCsQ6sUQiueoIQrHod9lPheNi50xIfc0aYcCaUaAmIBHYhwARX+VwcOL/lzpl+vixYSvo+
	oH2jPvOPYQwDYnC3Qc5+f7nlA3NLet8P466HB2w9AUdS8yduCkp/mSATVg3U5IaTmmmLWcYNQZF
	bfIcdlxeekOVohqcbmo8t5fuw5bkGoIs2xXWDoncjfmLSBlK+YfXb/adsKL1VC6vjP0GWFrZBHa
	BfrH0hZuy7xvlzVOTjm5fpu494RvPZ9JQuHilkgsn7vvohAiiAknHe1RQNcz4SQqbW6pJIsyG07
	nb8Q2wmgW/j4nBwe6QaFBrqYpjDfXI+4FOwL7JmQybokC5CQlkIweLQPBX8TDigjaE5eIIHD4zT
	JeDTsCmEdeFrVSuLYineulkGABlOaBiWgVG2uzBRDQfZIqF1iC167VyCWIKF3j/q/RSWuXW9fhT
	B46lzgchvfLtse1f8O8wX6QIy8kt0pIFhgLZCwNcYEHO/YtCpNVTufokuuDxXF60E54+SfOVJYj
	/INqPI/lhh8/kLUaFCqC+dJdSu6rIzG30YkdM9KTOi++8o2krrJHo2RXqJzEBMmVZx3lNB71jwt
	SjZ3rXlAhZXKZ9mCm2P/8JrtQaH6xYrKfBKbSUfxp/wos6S5YVH7jccJ6armX/3XiY+mw39c=
X-Received: by 2002:a05:7300:6c2b:b0:386:cf0c:8482 with SMTP id 5a478bee46e88-38a72622cc8mr2219037eec.24.1797510625165;
        Thu, 17 Dec 2026 04:30:25 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a9308esm18966137eec.28.2026.12.17.04.30.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:30:24 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Pavel Begunkov <asml.silence@gmail.com>, 
 Wahyu Febri Tamtomo <wahyuzeros@gmail.com>
Cc: io-uring@vger.kernel.org
In-Reply-To: <20261216113857.15841.0bfe6f01@gmail.com>
References: <20261216113857.15841.0bfe6f01@gmail.com>
Subject: Re: [PATCH] io_uring: pack struct io_kiocb to 248 bytes
Message-Id: <179751062451.55154.6852585505420503775.b4-ty@b4>
Date: Thu, 17 Dec 2026 05:30:24 -0700
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2

On Wed, 16 Dec 2026 19:38:57 +0800, Wahyu Febri Tamtomo wrote:
> Removing nr_tw in commit d46ab2c98aba ("io_uring: switch local
> task_work to a mpscq") left a 4-byte hole after buf_index in
> cacheline 1 of struct io_kiocb. Along with the 3-byte hole after
> cancel_seq_set and the 4-byte hole after poll_refs, io_kiocb now
> sits at 256 bytes with 11 bytes of padding across 3 holes.
> 
> Move cancel_seq_set into the hole after buf_index in cacheline 1,
> and move poll_refs back next to refs in cacheline 2 (as in commit
> 521d61fc760a ("io_uring: move req->poll_refs into previous struct
> hole")). This keeps poll_refs out of cacheline 3, puts the
> "linked requests" comment back directly above link, and shrinks
> struct io_kiocb from 256 to 248 bytes (1 hole, 3 bytes):
> 
> [...]

Applied to for-7.5/io_uring, thanks!

[1/1] io_uring: pack struct io_kiocb to 248 bytes
      commit: 8cd0a2c8e0dc92a2342eeaabf00d5281293ebc27

Best regards,
-- 
Jens Axboe




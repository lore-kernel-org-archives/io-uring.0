Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797534733;
	b=WNt8jdS6h6CLLIUZHp7gbPrqQpMedG5eayjExD0bywuHLSNYbKh7OHQnWpoFHrq2Q++l
	 SgSwLIfya6yph2vBrOfm944aAFvcnw6nMwme//nzxmDpSCHaXCoOyB9VNEmiboqgpmyE7
	 G0i4SQaKfF0Sxuj80mDeDfHnapc+tAd2Zn9LpVw9hM1Y/nxH/ScT5VI7Oi4T1V6rLAXbx
	 TJ3zyGFc0W0zti6V3FXEBXpR0FZAdui63fvq9+lxo99DE0X9GP1U1+DqFmBjOoZOy05hk
	 eXSYTqn7MCbrVSEeoHYF1kPRDWQcI2tofkyaHIriGor9KkGAu3EnJoKlRLPeEjLngrA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534733;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=+7hrE1w4viAN4tyzJHQZKHx/iyZWYDnYjfLaACvIFck=;
	b=iwGVOssEExt0LTuDiQwITElEX+rrl49meUIrtbi3McsIfzrngVJ87qsCtGhPNsoKxLry
	 /UfiCdqxwOajN3FycwLDrQAhATYHfhtWLF6yq1araWmv9Uga8MBnpgsIy3i7MtyoFYD8c
	 YKh20DnaJems3OHSWVKUcNyweA2H+vzU5Dh7Qb2H1rtHTmKTMbEjRHoYmr5V5N4KZ0ZAW
	 S8be9unZfNboN3Q8gIf9/IRG0zpYcCDEdOKc/CUxSGLYSw13j4m0E2kF2dnZ17ZBJpTYC
	 JUd08j8gsuTFKrkRIgJ0VYPS+sTcsFgQc1ePMqJzwvk2x6G9OKiHnxEXbWfwh5/l91g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mZenqBwC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 071E5606A31D
	for <io-uring@vger.kernel.org>; Thu, 17 Dec 2026 19:12:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 071E5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mZenqBwC
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6c930481f2cso1625312a12.0
        for <io-uring@vger.kernel.org>; Thu, 17 Dec 2026 11:12:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797534731; cv=none;
        d=google.com; s=arc-20260327;
        b=JLddfyKX5AjZ8GmN+x09JJq8DjUM3fwUjRTD9d4H5P4RqLqKlW2gCLwGtv+/j1Awy6
         UbbBAdq7nlbBE4EQZNPttcSkWzg+t/h63T0DqzBTRYRbf6NPMSTGANZGa0kNoLJQfNSB
         /y4G9gF2fGPX+90GtKe/TY6laIKLlKyW2Jejkyyq4vE2COW/EDE7vZ59ZIKVX8NMAwqR
         18uWU4DsrY8NqSRnBH+V1COsOhpV6N57HlZ8o7HG0+efC6nAfBzxo+WP8nGSe4yn9vOP
         R534RcOIBnhH8MXgoxtcBmwfUzKNYZePFfKBp3yqCVO9mV5iV2cgNZYYkdnnR1Ii1P3l
         9EPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=+7hrE1w4viAN4tyzJHQZKHx/iyZWYDnYjfLaACvIFck=;
        fh=TpDUZgqRQehtXjW5UX2PCi9UqMMWgPR2d2I5xSefKWU=;
        b=PK/V6IrqABx4PVWsK8E/vr4Y2vgH+W0YopTxV+z+x9KJLrVJ0o/XpbQ6e+oz9lJEol
         xgzL86/HFI6+i71ISziTFvCXimQbchgLN12NxcXVHfVWp7T6/5UXbKIDz+R2lr+/zEpm
         h7OQSmaIlwQd/sz+Y5gh5WsvFtZ2KvkavyTNpUiqjzY+b4x4P0zi5kJ+PoJTBi2fUKDF
         xiLcdCiJfVDY1d7Tfv5adNAgccef5g8B2SWhMKwq4aljglLVFlaLSWcgp3F5YW9Wr0im
         a/keKeLe0EtFNFRhhAPBourNN6cS0NhRJLjcqMJDTT+YgcLLX4B6cT5aOANDUO5SE+a0
         hxHQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797534731; x=1798139531; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+7hrE1w4viAN4tyzJHQZKHx/iyZWYDnYjfLaACvIFck=;
        b=mZenqBwC745PtbD4fhTXSRoqXtA6Jqu1L1i0bJ6z7TfgZpz4+RZNPgajzh8YzDyRbL
         fTuz2ChuBY2gOEaKkAwClH6Sd4CnPrWcgwjeC940aYoQKWDK9MGF1eAaSiiS2epiChxr
         FIJ/PbMQzaGTH6kifnGBwu5RtULYPqHFvThQR7BA9tvV/mTn0HmntbIJjnpM9+vZ5fVL
         KVVPHwRBeKSLo2oRH6Kw8G27ehROlYY2SOm4yZPaEirz71gO/NgrdAzjAFET0OCs4hGs
         X2SvHNxptooDUqh6jAUnz4eHuy6TSc2EKXuXg59qIGxqfJJ5ELDTBwSdkEo4yFdSFM0y
         BenA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797534731; x=1798139531;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+7hrE1w4viAN4tyzJHQZKHx/iyZWYDnYjfLaACvIFck=;
        b=RkDxrQl4CeQan/THNAXjz76s0Pj3vfEfPkP9TdOThC2c997JbcySmcT7PKxjtwPH77
         ksCgRlC8Tuz/GC8+MhazXelWl+29mXanyc1HMT08yx+Kj+fdj5GcRsMG/HOzz70EPhTV
         C9ZWIZh2uYKaQvFfx90m5Z4RU5faqBuZ4UqOo4Q7rGfk/vRV8aTGSUFON+RJEl3kSs8u
         WJyj/ahTzB4emcxL6kdIkfvns+xc3GCTV0lM/RRd4jsPrmKYp2SCNYoL74wSq8WuOQIY
         ygq9FI2ZlcxpzypBdrHPecXpeKzgOyOXhZ9ZQ2JuvoWIEp/YuLo2uy89sEMVrB7jSphc
         Ax9g==
X-Forwarded-Encrypted: i=1; AL+hErHSLjBhhFi8OFqbLKtreu1iatnrBOc7jYXQNFMhSXsa24QFovl/zjg5wXEk8fI218wqYsGZ0UKxKg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFOCrLmGxaPDP5X5lVK40OOf9tLRb92U6NMdFojFqEPjOMQa2GD
	eJ33pPkXkJxeO9Pm7urZn92xSxUkgKCBg2PDiUY+O1SC67bYJovS2LIUsxLv1LtOxNIkEsZuaiE
	M2mCqGF4aDUFgbQnr00HodPODR/OT1Xo=
X-Gm-Gg: AZFdTZcBT9X84O3OMXctMcSiK7ws+HVbvqYUE4a592nPgbaRVXvR3aTSSjBBVtQx8jv
	KeV2t/rutbwYecBl9AAYWmjaOm+zQm9eQn1OV9faT/q11d20b7TjMA4uSEClQU5ptmNvgYaAJ9F
	J0648UlqA33Q81iAF5fVl0vlfViXsVGYkyczmTB8KpMq4kGtVgBpFSc6XGGVUoLW4i9ndhj7RK6
	BPCC2cORmjh8WEFzDgCvgA2NjvlPiuuUiTh69oLSNm7VYgtkOC849bKPx+ZySEr6zwVKES6PzVA
	lc/Php55+fAnZOH885/31kYQz+0gwBZ0Bb9L/6LSouy/Y3KlGmMG45FSgsgP1Xwx9kj/r2fcVuC
	6SVv4KO7O45GmEKInSn+HnXRT5tIKVDZWuetpRLOmKxxuaSjBGEv04zfB
X-Received: by 2002:a05:6402:1d4d:b0:6bb:3374:42c1 with SMTP id
 4fb4d7f45d1cf-6cb345d6987mr1850926a12.19.1797534731278; Thu, 17 Dec 2026
 11:12:11 -0800 (PST)
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216165236.49641-1-technoboy85@gmail.com> <gulnztskwjkmdrupnmgaci45iie2nrhfy56qhwb2cxcmwidddt@png77tel5r5a>
 <07da5c7d-c883-4fc5-aa93-1c40842b3b2c@kernel.dk>
In-Reply-To: <07da5c7d-c883-4fc5-aa93-1c40842b3b2c@kernel.dk>
From: Matteo Croce <technoboy85@gmail.com>
Date: Thu, 17 Dec 2026 20:11:34 +0100
X-Gm-Features: Aa3M54rs_b4Sc8DL4z86g4qJahXIYjxbKJr57TZBtnRfYW0C6FGyemWd16_HjWk
Message-ID: <CAFnufp2KAY00pL0p8p=rj2tgQHxB6TATonKoOtpCjmMWkLAw7w@mail.gmail.com>
Subject: Re: [PATCH v3] fs: shorten I/O that would extend past the maximum
 file offset
To: Jens Axboe <axboe@kernel.dk>
Cc: Jan Kara <jack@suse.cz>, linux-fsdevel@vger.kernel.org, 
	Christian Brauner <brauner@kernel.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Ding Feng <dingf3ng@gmail.com>, Paul Eggert <eggert@cs.ucla.edu>, 
	Benjamin LaHaise <bcrl@kvack.org>, linux-aio@kvack.org, io-uring@vger.kernel.org, 
	LKML <linux-kernel@vger.kernel.org>, Mateusz Guzik <mjguzik@gmail.com>
Content-Type: text/plain; charset="UTF-8"

Il giorno gio 17 dic 2026 alle ore 17:55 Jens Axboe <axboe@kernel.dk>
ha scritto:
>
> On 12/17/26 9:49 AM, Jan Kara wrote:
> > On Wed 16-12-26 17:52:36, Matteo Croce wrote:
> >> rw_verify_area() fails with -EINVAL any read or write where
> >> pos + count would exceed LLONG_MAX, even when pos itself is valid.
> >> Such a request should not fail: a read should return the bytes that
> >> are there up to the maximum offset, or 0 at end of file, and a write
> >> should write what fits and return a short count.
> >>
> >> This breaks ordinary programs that read a file up to an end at or near
> >> LLONG_MAX, even with ordinary buffer sizes. For example, dd fails on
> >> the last block, where it should get a short read, and cat fails where
> >> it should get end of file:
> >>
> >>   $ truncate -s $((2**63 - 1)) hugefile
> >>   $ dd if=hugefile of=/dev/null bs=1M skip=$((2**43 - 2))
> >>   dd: error reading 'hugefile': Invalid argument
> >>   1+0 records in
> >>   1+0 records out
> >>   1048576 bytes (1,0 MB, 1,0 MiB) copied, 0,103536 s, 10,1 MB/s
> >>
> >>   $ (dd bs=1 skip=$((2**63 - 1)) count=0 status=none; cat) < hugefile
> >>   cat: -: Invalid argument
> >
> > Err, guys, is there a *real* usecase for this? It's hard to imagine some
> > application just for fun accesses a file close to 2^64 boundary, has larger
> > length and expects things to work... I understand that theoretically things
> > should be working like what you write but IMHO it complicates the code for
> > no practical benefit and only opens avenue for bugs where the shortening
> > will surprise some other code in the kernel.
>
> Agree, I feel the same way. If we could fold it in with existing checks
> it'd be a lot better too, if it needs to happen. Also not convinced
> that's the case.
>
> --
> Jens Axboe

Hi Jan, Jens,

Fair question. The 2^63 file is only the simplest reproducer, the real
problem is with large counts, and it shows up with ordinary file sizes.

I hit this while experimenting with splice() in cat [1]. Like the
existing copy_file_range() code in cat, it passes a count of SSIZE_MAX
rounded down to 1 GiB (0x7FFFFFFFC0000000) and loops until splice()
returns 0. With off_in == NULL, splice() fails with EINVAL as soon as
the file position reaches 1 GiB, because pos + count then exceeds
LLONG_MAX:

  lseek(fd, 1 << 30, SEEK_SET);
  splice(fd, NULL, pipefd[1], NULL, 0x7FFFFFFFC0000000, 0) = -1 EINVAL

So piping any file bigger than 1 GiB fails, no huge file needed.

copy_file_range() with the very same count works, because
generic_copy_file_checks() already shortens the range. And short
counts are nothing new for callers: the VFS already shortens every
read and write to MAX_RW_COUNT.

That said, I agree v3 touches too much. For v4 I'd keep only the paths
where userspace actually hits this, read/readv, splice and sendfile,
and leave aio, io_uring, the write side and FOP_UNSIGNED_OFFSET out.
Jens, I can also try to fold the clamp into rw_verify_area() itself
so the callers don't grow extra checks. Would that be acceptable?

[1] https://github.com/teknoraver/coreutils/commit/2f424e60d29df6ba0e654bf0354e238ee5ec90d6

Thanks,
Matteo

-- 
per aspera ad upstream

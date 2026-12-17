Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797535459;
	b=tQ7ARRmCT0gpEuxqkTzj20SMZB/igyyFZdnPQB3/3kGaf3oK3SLegk0OeC04+xVPnqIb
	 hT8W530SAZje3UvfEp/9VgF7GJC6gaYG07RwmyuhS8z4GW0YnfpRvtTACDxLQCRlHEtTQ
	 VlJi/H8WPyvIQYVPVYzBkVbMvDISphCAXI33As//yi4qMX63Q7XuEO86U7d1jFFCYtl/L
	 P8w/PsRzVfvt4sC9MyrlIWjj8jQYmLbAehKWZyXIed7I9U0GrSqVJqyMH2EonSydRxuKo
	 YNa+/hh1I04jpKZRu47Ywjj8+xpG4VAd7DtG6j3eLWEma2x7P7FAKup5UASN+hh0aAw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535459;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ybt9daKFaQ0vWgI8nnWcxO5DC5Q56hAAttzAW7xdlSA=;
	b=y4NXLc+x3me4BEO8dSWOtMH7HNSW+ZPLcMvVoBW+MGcmT8Uif3mgcmy0TA8hlkTFR1S7
	 5OqYS8lNDG0nd/wtD0OVH8r6yP4fhMlX+LPTJZos9RkMYQ5zAf11RnaaTBa79fHRjjbhh
	 tyWfHDY3WZAwJOTnZk1O1jHtjEXU10eITxjkGoV9wE9ZgII31/BIWJbHyvMY1hN2pu6pz
	 Cr2NkOyd2Ic2JKVRgHPeQ3GeohoqtGyO5m/RjreI5BJ+Qr1On69thtrsXSNYuGzK4ewsi
	 b86V+EtTGfST63HC1cJ59iW67fXShqAF4OZqyjnhKtfhtcxw4A8LGCA+64mL4fwD0qw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hs3z4ErZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABF12606A31D
	for <io-uring@vger.kernel.org>; Thu, 17 Dec 2026 19:24:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABF12606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hs3z4ErZ
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b86bbce3d1so1312621a12.0
        for <io-uring@vger.kernel.org>; Thu, 17 Dec 2026 11:24:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797535457; cv=none;
        d=google.com; s=arc-20260327;
        b=AH4JR4qzaMTUi+Lhz0YSVhhRVIqu29DvQOp1/i+/tblqWlOIB6mhtW8c5RvjkpV3fR
         aFH+BC3PpCX75Gn8VtGqkIESc9S+R7EzsDzncijEm2T2PjzieR1nINgH7exn5/s8vmVr
         AKMV1B5ispEef58mVg3n5i3Pgsppk90lVERNE+PfRLA6RD8Ao5wg7Pf7fG1aqlHSH6t1
         hXZlSYl11ogsZnntT7Apc4cZ7GgGLK2R1EuuZTlBtRhg81hPTFdTycaaNYBfHTb7Vqeh
         bZZR+PvJR0CoB6ld74PKUu6rhwf4t6ZUyDYp82M0OrgU7n/mckU9z99HNyCDJlTsUYaQ
         g7FA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ybt9daKFaQ0vWgI8nnWcxO5DC5Q56hAAttzAW7xdlSA=;
        fh=o18opw/vTxBUAF1Q0f5wUzXT0hqACzFJqwa+PbQaV5A=;
        b=BFbVVnLHQqcWSgKPZ5YeH2s/zjZ2mlEFp/hNndLdoovL8akxcRkDruYlcGtGeIHHWN
         bgrJeZv0zCepwtXJ1D4VseIcBPUUbuTvfIENmoBs/vNGHfKFWr5XnsCDnOUxWmTrQl8x
         dVcECVMLiaXhQfuXLLu/1xVl1iiUA1IkW+BjsFJgDxadpbAjyWsPfNSOR1OazYxIDEL9
         Lg5HFcjY+J43IWnlkR/Yw/9ckxiI+jpH+9SBNvbAZ2Dq9GWFlBcY2FO2MLquIaovGhdv
         cUh/U3ORB4QyqoyTOWrcey5mEFzH1BidyblCYSBtzs9x4mwpkmYiZ8KprU6jWYWjvlvb
         U/aQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797535457; x=1798140257; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ybt9daKFaQ0vWgI8nnWcxO5DC5Q56hAAttzAW7xdlSA=;
        b=hs3z4ErZHTT1Jpnhg0fA8YGJcE+xIEuJHC1MAexs8y5EO5Kls19olIKE/etWgoYGG0
         fRsME1Od/foblIQLf/14iM+FgJ59ScyJwO6VyL0ocSp6Ijhk+/P5r86KQsMYRcFTxUXg
         bacUJjiqJbhOuY9HotvNQjrPuHPnIgYWL9M3xjqxFSQtqDUiGVNWf+Ki6BNrH5Q74jcn
         P3jGjr5Z5QVEtlwA2tTIfC8RZmJonuxMJVhihUgluqZ4vlnbZNPnlBsPaYJ606J45hzw
         p8iqq8gYObhfrjL5qCw3biUCMu671K9ISfLfnStHBz7022vo+yBsfe5U3xyKwYgSnhtu
         cHUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797535457; x=1798140257;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ybt9daKFaQ0vWgI8nnWcxO5DC5Q56hAAttzAW7xdlSA=;
        b=1JRiIG+uAliT3JnvNcj+toC0Qw9T0bbZfuNbJ57LJNAMIu3+CeiaFRgQ/X9EXVORIl
         pyptQR64unEqEW3o7oV4Cinsu5BDYcwFBliRDJhtUse5BiAXSqAl1glYw92Y+hDF0AWj
         f8mMX1DFodNZuRs0oBOOeE204lKn/3rvNqqdiWc6qu25qIec78ItUkWd2/A1DsZtjQmS
         EnqP71nv5TJxLCqMpHFaYFwFR0jweW0oeQNNXIBe/9UfU30nQQRV5v4pLmZb8QZIjaLJ
         Uov2HhI6vR45MnfTkteCd1JgSwVfwuXbQt1mQQ0PTZsrekptQPHGueA1TQXjDQKZTPOr
         HPNA==
X-Forwarded-Encrypted: i=1; AL+hErGJbW9lbGHfez+4dXKuMQX5YYrki0bppuMToDOaEbbY7+kiU1Ns5xENUCjoel8rVwevnzZv9nxpDA==@vger.kernel.org
X-Gm-Message-State: AB4q+uF3rD+UJuDJs6LCSHnhNP3L4mmIfOBCI+y/jFI7sttqq5s/F8Oq
	Ee5kb0YK135Ni3xS5vXLoRJFwOUzWGubO+jXgZQ3zmaNBcx3ZahMeySX9o81FHtm1PCtnycK/J3
	O7w58EHnNPSxCyO0OasPh772recZm/SM=
X-Gm-Gg: AZFdTZcZPpRSgQYuxMnI6+yVT58HeduDNy18w/7euJ2KVv0TVEd3gxx+TmGhxUWjN5N
	jBCE1Mg9/DjH9wx+6nePO1TgMXX18cd6gRbxX31eaJszMx9bDB12Gc7PA9bb/YMFpaupNWiFfM2
	EeIScjzAcMyHi0urWQDQbWteiTYVpKLwrvYuE+xyZJLkxmn27H7VZNt89DVojaiuj3aHandchbI
	hXHEBWFNt3D/nNKYgwkBtRZmgNkFpn7KquA5yAlKmnQCMZ2DQteXkT69WgXw+hLeYUxedvL7qkP
	vmiXGju9vPJCtt0owT1jCCzfD2EzwdHMjPdEa0P96wCiSeXAOrS2LRwyNfDgbj8yyKwSzBfrXZe
	KY3IetnIIL3MzBvoU0lBLL7KGDnNz9jxh/6eWszs1C87YOPLbSeuZ27J06GuZC0sbno7HYpzaxa
	XTTyA=
X-Received: by 2002:a05:6402:1585:b0:6c6:2dec:7017 with SMTP id
 4fb4d7f45d1cf-6cb348bdf9amr1853555a12.14.1797535456720; Thu, 17 Dec 2026
 11:24:16 -0800 (PST)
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
 <07da5c7d-c883-4fc5-aa93-1c40842b3b2c@kernel.dk> <CAFnufp2KAY00pL0p8p=rj2tgQHxB6TATonKoOtpCjmMWkLAw7w@mail.gmail.com>
 <883e11a2-6634-4d0e-ba7e-e6e21cecc235@kernel.dk>
In-Reply-To: <883e11a2-6634-4d0e-ba7e-e6e21cecc235@kernel.dk>
From: Matteo Croce <technoboy85@gmail.com>
Date: Thu, 17 Dec 2026 20:23:40 +0100
X-Gm-Features: Aa3M54q_VMaBKhsgefkqzGeQPu-0ptnKZigE3hbZH5_M1qc6vB1jw62OdSU7lG4
Message-ID: <CAFnufp1NeUHZ9sV=3a-mmU_NZowr6ecDpKUQdc_vkEf5nx2fkQ@mail.gmail.com>
Subject: Re: [PATCH v3] fs: shorten I/O that would extend past the maximum
 file offset
To: Jens Axboe <axboe@kernel.dk>
Cc: Jan Kara <jack@suse.cz>, linux-fsdevel@vger.kernel.org, 
	Christian Brauner <brauner@kernel.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Ding Feng <dingf3ng@gmail.com>, Paul Eggert <eggert@cs.ucla.edu>, 
	Benjamin LaHaise <bcrl@kvack.org>, linux-aio@kvack.org, io-uring@vger.kernel.org, 
	LKML <linux-kernel@vger.kernel.org>, Mateusz Guzik <mjguzik@gmail.com>
Content-Type: text/plain; charset="UTF-8"

Il giorno gio 17 dic 2026 alle ore 20:14 Jens Axboe <axboe@kernel.dk>
ha scritto:
>
> On 12/17/26 12:11 PM, Matteo Croce wrote:
> > Il giorno gio 17 dic 2026 alle ore 17:55 Jens Axboe <axboe@kernel.dk>
> > ha scritto:
> >>
> >> On 12/17/26 9:49 AM, Jan Kara wrote:
> >>> On Wed 16-12-26 17:52:36, Matteo Croce wrote:
> >>>> rw_verify_area() fails with -EINVAL any read or write where
> >>>> pos + count would exceed LLONG_MAX, even when pos itself is valid.
> >>>> Such a request should not fail: a read should return the bytes that
> >>>> are there up to the maximum offset, or 0 at end of file, and a write
> >>>> should write what fits and return a short count.
> >>>>
> >>>> This breaks ordinary programs that read a file up to an end at or near
> >>>> LLONG_MAX, even with ordinary buffer sizes. For example, dd fails on
> >>>> the last block, where it should get a short read, and cat fails where
> >>>> it should get end of file:
> >>>>
> >>>>   $ truncate -s $((2**63 - 1)) hugefile
> >>>>   $ dd if=hugefile of=/dev/null bs=1M skip=$((2**43 - 2))
> >>>>   dd: error reading 'hugefile': Invalid argument
> >>>>   1+0 records in
> >>>>   1+0 records out
> >>>>   1048576 bytes (1,0 MB, 1,0 MiB) copied, 0,103536 s, 10,1 MB/s
> >>>>
> >>>>   $ (dd bs=1 skip=$((2**63 - 1)) count=0 status=none; cat) < hugefile
> >>>>   cat: -: Invalid argument
> >>>
> >>> Err, guys, is there a *real* usecase for this? It's hard to imagine some
> >>> application just for fun accesses a file close to 2^64 boundary, has larger
> >>> length and expects things to work... I understand that theoretically things
> >>> should be working like what you write but IMHO it complicates the code for
> >>> no practical benefit and only opens avenue for bugs where the shortening
> >>> will surprise some other code in the kernel.
> >>
> >> Agree, I feel the same way. If we could fold it in with existing checks
> >> it'd be a lot better too, if it needs to happen. Also not convinced
> >> that's the case.
> >>
> >> --
> >> Jens Axboe
> >
> > Hi Jan, Jens,
> >
> > Fair question. The 2^63 file is only the simplest reproducer, the real
> > problem is with large counts, and it shows up with ordinary file sizes.
> >
> > I hit this while experimenting with splice() in cat [1]. Like the
> > existing copy_file_range() code in cat, it passes a count of SSIZE_MAX
> > rounded down to 1 GiB (0x7FFFFFFFC0000000) and loops until splice()
> > returns 0. With off_in == NULL, splice() fails with EINVAL as soon as
> > the file position reaches 1 GiB, because pos + count then exceeds
> > LLONG_MAX:
> >
> >   lseek(fd, 1 << 30, SEEK_SET);
> >   splice(fd, NULL, pipefd[1], NULL, 0x7FFFFFFFC0000000, 0) = -1 EINVAL
> >
> > So piping any file bigger than 1 GiB fails, no huge file needed.
> >
> > copy_file_range() with the very same count works, because
> > generic_copy_file_checks() already shortens the range. And short
> > counts are nothing new for callers: the VFS already shortens every
> > read and write to MAX_RW_COUNT.
> >
> > That said, I agree v3 touches too much. For v4 I'd keep only the paths
> > where userspace actually hits this, read/readv, splice and sendfile,
> > and leave aio, io_uring, the write side and FOP_UNSIGNED_OFFSET out.
>
> Not sure what that means, why is userspace only hitting it on those
> paths?
>

Hi Jens,

Indeed it doesn't, aio and io_uring hit it the same limit, just I
don't have a real program doing that.

> > Jens, I can also try to fold the clamp into rw_verify_area() itself
> > so the callers don't grow extra checks. Would that be acceptable?
> >
> > [1] https://github.com/teknoraver/coreutils/commit/2f424e60d29df6ba0e654bf0354e238ee5ec90d6
>
> Yep I think that'd be much better honestly.
>

I'll fold it into rw_verify_area() instead so all callers get the same
behavior and nobody grows a separate clamp.

Callers that work on an iov_iter will truncate the iterator to the new count.

Thanks,
Matteo

-- 
per aspera ad upstream

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798735964;
	b=DNbDOkqGfDFTRUsDtdQmuj3ETvx9SOupMTXrdL/ytAZlik8lOEcxpDuZtGkHPb4EZLe/
	 P8ABjEhSOSwSVmTHWpQqmD+S+4uwd9sFDym4hkcDvJ9O45Rt5Tvj990sV2Hxdd/T+oBC/
	 7AmoHIfOhqZsLjMyRwuGCwayqskyJWIzbDJVfg7KkkkT+17RohioBuBM5wp6kUnYrCwd2
	 vJo0dOmc6pBW2Cq2q8xHhlZnv7OhpzqWeo+In+U7bI2PB+EiOw3L5dmpzycAQbW/kFZbH
	 JjgeZJWmTYA3Nnf4fLrcyKEfHhK+y2lUMEsckgBC3d9A/7NZkcAjowz3pan4EYIOJOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798735964;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Content-Transfer-Encoding:From:Mime-Version:Subject:Date:
	 Message-Id:References:Cc:In-Reply-To:To:X-Mailer;
	bh=u/KrAVUX/I6cfJQC4z6f6i6iOYLLDoAKCvrLWEsJ00g=;
	b=3j4FGZbZ6PNu+mgr0pW6nGsS/8uPAejKofWULNcCKo7vu/VVqYPnQScrbTQLV7pAAsKT
	 ckVmXs4fqBQBpMZyGefMpImG7eP7qtxYF9U555swx4eqd3XeZDFyo86Kup63ajzJvqzi5
	 EWf/tqXg7bXYVGmm+PnWOqmiskdBkKEywaXY4l/CnWOWHaE6ADzupLId8A1CK0ywTBn+n
	 nN+hTwfgEAUZJvKPBxPz/zdb8lMDv/HYbBzdYUwKPB95LFjOfb+OPMTNu4jVLpoKWsDNd
	 x4u4W/6FfVrt3cA9E2AuVKQs2ep+piZCwqJ5fe7KECntwzf/r0VQ/1VzkbsqvyyiPEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amacapital.net;
	spf=pass smtp.mailfrom=amacapital.net;
	dkim=pass header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=XupB+yda;
	arc=none smtp.remote-ip=209.85.160.52
Received: from mail-oa1-f52.google.com (mail-oa1-f52.google.com [209.85.160.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A231606A31F
	for <io-uring@vger.kernel.org>; Thu, 31 Dec 2026 16:52:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A231606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amacapital.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amacapital.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=XupB+yda
Received: by mail-oa1-f52.google.com with SMTP id 586e51a60fabf-526bb00d4easo3429976fac.2
        for <io-uring@vger.kernel.org>; Thu, 31 Dec 2026 08:52:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amacapital-net.20260707.gappssmtp.com; s=20260707; t=1798735962; x=1799340762; darn=vger.kernel.org;
        h=to:in-reply-to:cc:references:message-id:date:subject:mime-version
         :from:content-transfer-encoding:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u/KrAVUX/I6cfJQC4z6f6i6iOYLLDoAKCvrLWEsJ00g=;
        b=XupB+ydaZQBgaZ8u7m9CQSj5duyIhgqnbWxUVNIkKXHpEvFfzUgabJJNtVPZL/jCyl
         x11/qHyNUvIVoILrK/+YiFCLi3Sr9fglxfNhrX/3xsrZ4pYlxhDcIG21yciRgzewvuO/
         AnsDvnLMYgx7mZxYyIMjf5GcLwsSYyz2qq9k3FT82ig/tHSzJgFBGySlU6n0Ny/8sVha
         hQvEU2M5istbH0yoFIYSO5q7BPTlZggghG7PvlqyyrX7rZqn2XqB1KPV2BSEP49VuC2z
         7Hz3yqQ0xlZqk0rN4MK6I3qBfD5Xl2eIyRk3ldtg2x142AFtQMTJ73EOQWWC+8/1VNdA
         SAPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798735962; x=1799340762;
        h=to:in-reply-to:cc:references:message-id:date:subject:mime-version
         :from:content-transfer-encoding:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u/KrAVUX/I6cfJQC4z6f6i6iOYLLDoAKCvrLWEsJ00g=;
        b=ELdws7d4ZmuudO2ci3Iuu3BX/Hju8RpUmzFgooBMbu/jKmrzIgp+O7d4NeIf8xtFLU
         v+HNlc/X5CiqE+hF+q25g6O1A0bnKmIIfkM/SggKZPVZm4lGcDnu0WVJ3Ozcf0RamwCN
         pJ0cVsGGYcaiPx9mcKIIy3ZJbYZRxiHPYc51wcWG4Ckg5fdzY6dLY5eIym4/IBDRissL
         /GOtiT67hUoN0YpeewfzmmM3rUKdCHozUH5x/4gYu3fc0WT3A/ALF+EQY7EBN6WB8moT
         YeQRHhfXTWqyw6rEOcYbW7m/CQvj4SjklMAKm95xBBdugLGOT8DgFgGGw2T7NNbXKD/T
         ISTw==
X-Forwarded-Encrypted: i=1; AL+hErGxeOg+t28u1ZHkqDTIaLsQyCypOxO8fGjkaLpx9zIJ0IlM9E9A8O3yepI9dW5ftVT9qeciNtDCzg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGCE09xlnmsYKcolkNVkvtmD8d7r32whaU4WfSOOw9dQuk+8uVF
	4lwyKAq5ruLlQ0foQ9Fuwn4TAXBeY3rvgGuAPc6HCCtkMuYCpJqgDu2SYOn7468mTQ==
X-Gm-Gg: AZFdTZeSo8zFWMkWvevwdPuHNUD0Za0xbN1yiB4Hh1XoiU5hMZJ2b1s36bmSp4/AW54
	T6zKu3ImH8sJGNB4nzLQBhUaVM0zivujtKfDHQwOpOcqNXswbFnEEBfbeuc6zip5a9/EhvzIxV4
	yM/exDjyoNp9h3EGey4kXvhC+gpVtCPQId7COvnFdiLv4W2SozXIsqjU4tPGqmXujZsbzXDSILp
	1c1caHTrWrDqdnBePZ5Nv5DQMgpSzTivPMFnO9xFBzcQ9/Pv7nSICcjmg1Bno9VqwR2FXBR4aZN
	yDhpHwKLjkgp4BMkvRxJ5SQbfqun0EKLem4X3miHMJanblisrA7O5KVZQ66l+k80cZaKTc2xJk3
	NvQn/XMHXkCHtTMH0C0a/UgDWA4tCEbI/N/L5Svbn+wtYamQkvAc2XSj9+Ypgzcz143cyn7vzNz
	1PRCs/HddzkFngFLKwsAd4paPQLMTb5SA2XA3WbpiezkCTJ3Ztg9aR7VUu3iGTz33MO1rUG3r9j
	tS/xGq+0xliiLUKFJhBI+FDTZaj6qDiAHjzRVPooT0/SUhLSdXVTtpeEjkz7FDquUfIXT+TDleg
	cnt263P36L0kM8JjVm3ZMZGfTeoSRPdq9Yq0g3+ZG7geCjo1COWJRzUnbeA28yvCZdZWiRZD+QR
	iqgyZ
X-Received: by 2002:a05:6870:174c:b0:494:9254:5b75 with SMTP id 586e51a60fabf-51a7741b88amr24382904fac.27.1798735962538;
        Thu, 31 Dec 2026 08:52:42 -0800 (PST)
Received: from smtpclient.apple ([172.58.167.242])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-51b31a3c9acsm23307754fac.3.2026.12.31.08.52.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 08:52:40 -0800 (PST)
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
From: Andy Lutomirski <luto@amacapital.net>
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (1.0)
Subject: Re: [PATCH RFC v2 00/15] fs: add seals to open files
Date: Thu, 31 Dec 2026 10:52:26 -0600
Message-Id: <0B59E4AA-3E2B-4CFD-BABA-86873AD477F5@amacapital.net>
References: <104f4309d22e1b78de64d7f2e73f2a9f9e16e91e.camel@HansenPartnership.com>
Cc: Andy Lutomirski <luto@kernel.org>, Josef Bacik <josef@bacik.io>,
 Christian Brauner <brauner@kernel.org>,
 Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>,
 Jeff Layton <jlayton@kernel.org>, Chuck Lever <cel@kernel.org>,
 Amir Goldstein <amir73il@gmail.com>, Miklos Szeredi <miklos@szeredi.hu>,
 Sarai Aleksa <aleksa@amutable.com>,
 Alexander Mikhalitsyn <alexander@mihalicyn.com>,
 Jann Horn <jannh@google.com>, Kees Cook <kees@kernel.org>,
 =?utf-8?Q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>,
 =?utf-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>,
 Colin Walters <walters@verbum.org>, Paul Moore <paul@paul-moore.com>,
 Serge Hallyn <sergeh@kernel.org>, David Howells <dhowells@redhat.com>,
 Jarkko Sakkinen <jarkko@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 Eric Dumazet <eric.dumazet@gmail.com>,
 Kuniyuki Iwashima <kuniyu@google.com>, Abeni Paolo <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>,
 "David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>,
 Simon Horman <horms@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jiri Slaby <jirislaby@gmail.com>, linux-fsdevel@vger.kernel.org,
 linux-api@vger.kernel.org, linux-security-module@vger.kernel.org,
 keyrings@vger.kernel.org, netdev@vger.kernel.org, io-uring@vger.kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <104f4309d22e1b78de64d7f2e73f2a9f9e16e91e.camel@HansenPartnership.com>
To: James Bottomley <James.Bottomley@hansenpartnership.com>
X-Mailer: iPhone Mail (24B156)


> On Dec 31, 2026, at 9:20=E2=80=AFAM, James Bottomley <James.Bottomley@hans=
enpartnership.com> wrote:
>=20
> =EF=BB=BFOn Wed, 2026-12-16 at 12:31 -0800, Andy Lutomirski wrote:
>> On Wed, Dec 16, 2026 at 12:20=E2=80=AFPM Josef Bacik <josef@bacik.io> wro=
te:
> [...]
>>> - Only the process that opened a file can seal it now, instead of
>>> everybody with the same uid.  Otherwise a child could use it
>>> against its parent (G=C3=BCnther).
>>=20
>> I continue to think that this is problematic.  And I still kind of
>> think the best solution is to make sealing be an open/reopen-time
>> operation instead of something that one does to an existing OFD.
>=20
> For container managers that's not going to work because a container
> manager likely wants to do privileged operations on the fd before
> sealing it and passing it on to the container (say
> creation/modification of configuration or attestation data and passing
> it on read only).  If the system only trusts the container manager so
> far, the latter may only have the bare fd to work with and so might not
> have enough access to reopen ... unless we add some kind of new
> O_REOPEN flag to openat that actually does a reopen of the underlying
> struct file*.

That=E2=80=99s more or less what I meant.  Imagine a syscall like reopen_sea=
led(fd, seals, =E2=80=A6).  It opens a new OFD referring to the same underly=
ing object but with seals attached.

Windows has had DuplicateHandle, which does approximately this, since the ea=
rly days of NT.  I grew up programming on Win32, and this is one of the thin=
gs that I thought Windows did much better than Linux.

FWIW, Windows has handles that have privilege masks, and multiple differentl=
y privileged handles can refer to the same opened file (called FILE_OBJECT).=
  We could do this too - put our =E2=80=9Cseals=E2=80=9D or privilege on the=
 fd, cloexec-style, instead of on the struct file.

In fact, I like that idea. I think we will also want bits like on on cwd, ro=
ot, and the results of path-lookup operations that never create a struct fil=
e (all the syscalls that look up a path and do something like readlink, chmo=
d, etc).  Having a privilege mask that=E2=80=99s an independent object as op=
posed to a field in struct file might give a cleaner implementation.

Sometimes a good way to design something is to find an existing system that a=
lready did it well :)

=E2=80=94Andy

>=20
> Regards,
>=20
> James
>=20

Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796860151;
	b=KvNtvXm1LGSll2FQwL8DyiFGIxnklfyH6JoBe/MMbwuC6u4Hfk6SpIQ8mCjhi/p1s+XW
	 dWAvDx0L+EsbTMMNfzffBzcFAkg7hkUEq9AlNIY75XkSJvNZSaYaH8kbYTPYC+51tzP+P
	 XRx7Hzws4t+XDWLY92ZScWUrjn86CNuD0c3EwBHQnbh+f08ePOSN2LeUY++KXaJAwE3ch
	 hsYNvjpy34x1KGq7I/aTwp2IGSiGU6Fz5mVNnH8auad9nIZ/5gbt+jpnLvL/21CUQjsYH
	 YsgSLw7muZfU7O53X/X59QQKm+hs5cwRQPe8obRkoQp0GKsP6Yd+P+JSjCvAl2oFVWQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796860151;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=P356KITIWX1LVmXiqupZwt7GNNyewRfu+MbcyYX7X9w=;
	b=kZYJSqGF5v1tKixjPurK3skFOvwppUXjC0bQqcoECnxqLU2vvasJqIzju/LiBKbnZB8K
	 aEpPoB8i09Go9SvSyBMmQLq08yzZUBoiZ5BIHTeeB+nvOYBTN8TJMrOvpH5IupCIP6fRn
	 zlo9aPH5MZ6CrU8tyKKtRi4yB55zAi7Bc0wetQlQqBtZ23NXo9+VPARitXU9ImSTPGP2W
	 8W/kPhAOwtJXVvnoFGU5IR07y5SvOsLoUhH5Kb0towTgARrFoCmWZIulZ3oQbrYPdRx3G
	 qzsnuIcx1OhTJG2+VhM5UNg0qsNdOpQhnYhFZ88zmLPG4hpGhq4nLzdrfzIAVW6TCMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XRwOxSac;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CB57606A323
	for <io-uring@vger.kernel.org>; Wed,  9 Dec 2026 23:49:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CB57606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XRwOxSac
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f05b465cd1so10799075ad.3
        for <io-uring@vger.kernel.org>; Wed, 09 Dec 2026 15:49:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796860150; cv=none;
        d=google.com; s=arc-20260327;
        b=Zme6sWXQLzLAjnlc25vVfO5nhs6/8JhrP0x0hZTTlC1wDQ+5o7mh/VuqBZ3EXDqrDc
         FigE5Dp4RhSmAtefaHuMmk5Yky3piyYa4TuvLJ/ihg8w/i/Y4SFNpRnIBQ2M+OeWRAzK
         AzSTYSCo/XOTInmbB56LTcyUaQ3vjTNiJo/xbetUQ3gF22eHDjk7y34MOjNbQJ3q6+a0
         gV0PN9UwqqGA1WQAVGrWzkNnQGM9ku2Q/hLcSXgkU+t9/fjCQxOIU3rAKF7vKGSfP6yJ
         DANk93UAjQBJZrEGC3GgKkzhkV0FnEvEd58KtCxOpzP8NZMRVug0Bna2vCjQkQk7MTzB
         qRqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=P356KITIWX1LVmXiqupZwt7GNNyewRfu+MbcyYX7X9w=;
        fh=PDLoTBSuvIXCRIVnWbr4kbPWbn4V4i2LFB8E8PNyggI=;
        b=eqI1LkF4OvEWvRjNmedt8IJW0iZMMbJO3c/AFrRe7l2hpbt2e4j+0a32D44Zd6+ioV
         m4Xl7Nnp3XANRSENi6Rcw1DnKpvbcXfUeYp91+ZKUpJdKBm1d8CW51xGP1Y+AIEGIP1l
         advRbAg2OJIHcvbVBS9R4xxH+d9yONdUC8Vp6oGLjpbubuVi+xuI0hAWPe4KqAK3mHce
         /vS7pDqWGJO7b6pgfwGZv4GeZrDWrJXxd+vrA0HSBNpSI4UkZ/UA4nsHqAbf6cjBmy8x
         QspPDfFwXD+6k0MLsjuE7OzV93qL3/c9eXYhhEhe+E6gOSc91PH4n3mdhVI8fMA7B3Jd
         ndCQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796860150; x=1797464950; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=P356KITIWX1LVmXiqupZwt7GNNyewRfu+MbcyYX7X9w=;
        b=XRwOxSaczNvuEmB7Hu2wY6YppD8p8n0JLfjTO4RqYcLBVWFx8kIryhivypqadVya9D
         71eUwTsRwUJbRX3oGP5gbS/PpJ1fvvfq5Yw3/oiwyNnsdRamHWsa5F97d9magbI5JsjU
         tHJa95Nvn8JPhephHc/8y+82yZtUS2eNReZrYRZR01HLokMYhwVyGFKCO4wIBDSUiD2l
         tXmmXw7z+/YmzcMbPUUteKdeTVFjUzF+/R2/+CcCOr82FixvebHw3L8z8MA5tGZ8sNUF
         1MhVPAvNhHCWF9RFSjJxDG1q7rkGTkPJ2fTn0yvR06jkseUqkZXv8IYYXYQ/9ZPMThlJ
         frlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796860150; x=1797464950;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P356KITIWX1LVmXiqupZwt7GNNyewRfu+MbcyYX7X9w=;
        b=qnHWw2FLJ85g+a4pJUCGC/5yas4NkzE3+YkYv3NA3/Wn4zMj9X/k8TaQ4XEyh1CmR4
         2Y0Cnuc1repdizcMNl33OMPJwhOrLK1cZp5qat/PFOw5vPX7KQnQlkz6nnmVMyhOM2gW
         e9lePBtTxUmdZUcAr817mOBr0Pjwi4x3KmU263+BNCFyUXyyjL3X+8V7HTcffSyJ2LX7
         NyAc7ICjvZL+Rsu6mSXA89kukk4nUk3k8lhdcNhs0HY/Hv7ae/6YO67Mr+j08M7tdHBs
         jWRSvF5gTFbrHBP3LYBGAvyZgC9o+X9arhb9A+6TLGmYtAEdBVZ3CJVadeA9SL/oVlOZ
         TQzA==
X-Gm-Message-State: AB4q+uFLb3IsS1QI2nnNHdVB7LGDKGs8z9MfP4D5/WUvYlDO6sjgzIul
	my+CwUhnEMMTd+zhwM7rLTv5hFgpM890PG1YTUEnsZiGH4Vk3E6/cQrJzmx3Dbn5ms4tHBgf0uP
	zb8BlPLgy8vtOBaNXBxQEOnCwSzHrTy4=
X-Gm-Gg: AZFdTZfIadU88UlarjQW/8mY/ebpgSQ8gid/MO6msWDrJj3kJljIBhPXzv/9yIbAAGO
	AhA2FjmIIQa6zsMmKxxNi9di2SLZrQbP5DBjMb17aZH+9Cod+fyplHjpu0NEZzHLPHNYHyPcYc2
	U4i3hxzkFfqXSAlFLKeNFRJhiXonl57zpm1NvTZ4IjcJiX4+UdpSR4u6Q9qYrWaWHkbDrgS7KCK
	/t0xYA4Jmf0aKJDuCSI22xNadjqM5ZAJqA7iE16BenjHVl2qn0ABUG6PvRcyce0fVsTMDonAC0z
	dZA/SUOyiRTEIFvBGBlyoPtzTr5UAIq4fWy8qRgg8cHwao3Omi1k6tpmIXgyT022bZKoNFX5fpV
	M0DokjPO5plUy4n22gdwhmBqXRSaaL9hmNRmtAlFpjJ02IS458xaB+aMsIRtjmSiQj7o5BCYOC2
	Qrz/UylKQMS4450aktnsUpwDI2fGBOuNsDC+AvySJf5wGedrBprUo=
X-Received: by 2002:a17:902:e884:b0:2ed:3d3b:c5f5 with SMTP id
 d9443c01a7336-2f42c557f2cmr43347015ad.64.1796860149769; Wed, 09 Dec 2026
 15:49:09 -0800 (PST)
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAD_UzBPaRF_BDH9QPP_FoXjyXr-48Rm8cY93GHsccCAqiKN7Xw@mail.gmail.com>
 <1f87249c-dae8-4536-bbfd-8030adbeb52e@kernel.dk> <CAD_UzBOJ6oGRdmbMkspP7vTNaa53Tf1rxkO+9OXFyeKOPpteuA@mail.gmail.com>
 <754ec879-0228-46c5-8206-3b25ba81bd22@kernel.dk>
In-Reply-To: <754ec879-0228-46c5-8206-3b25ba81bd22@kernel.dk>
From: Phong For Work <phongforwork06@gmail.com>
Date: Thu, 10 Dec 2026 06:48:58 +0700
X-Gm-Features: Aa3M54of5GGv5SVxQfmGXOjoJyyo1EqfLglZgIV5gvF1vWS-RHUvim9efubgUj4
Message-ID: <CAD_UzBOV5E5jQNJuf==evBE_W=O8nnU7eDzCUBhL+-2gC-S1mQ@mail.gmail.com>
Subject: Re: [BUG] io_uring/bpf-ops: closing a stale BPF_F_LINK link
 unregisters a newer ring's struct_ops
To: Jens Axboe <axboe@kernel.dk>
Cc: io-uring@vger.kernel.org, bpf@vger.kernel.org, asml.silence@gmail.com, 
	ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, 
	memxor@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Jens,

Yes, happy to turn it into a liburing test case. I'll send a separate
[PATCH liburing] with the test under test/ (using the existing struct_ops
skeleton framework), with a skip for kernels/configs without
IO_URING_BPF_OPS or CAP_BPF.

Thanks,
Tuan Phong


On Thu, Dec 10, 2026 at 6:41=E2=80=AFAM Jens Axboe <axboe@kernel.dk> wrote:
>
> On 12/9/26 4:32 PM, Phong For Work wrote:
> > Hi Jens,
> >
> > Thanks - tested your diff.  Applied it verbatim on top of v7.3.8 (the h=
unks
> > applied with offsets because 7.3.8 predates the .validate change), buil=
t a
> > kernel with CONFIG_IO_URING_BPF_OPS=3Dy / CONFIG_DEBUG_INFO_BTF=3Dy, an=
d ran the
> > reproducer (plain-text C source inline below, no binary attachment).
> >
> > Before the patch (pristine 7.3.8):
> >
> >   [+] L1 installed map1 on ring A (fd 200)
> >   [*] link M2 while ring A busy: -1 (Device or resource busy)
> >   [+] L2 installed map1 on ring B (fd 200 reused)
> >   [*] link M2 while ring B busy: -1 (Device or resource busy)
> >   [*] closed old link L1
> >   [+] link M2 after closing L1: success (fd=3D8)
> >
> >   =3D=3D=3D=3D=3D RESULT =3D=3D=3D=3D=3D
> >   VULNERABLE: closing stale link L1 ejected ring B (map1 registration
> > made by L2);
> >   ring B was free for map2 afterwards.
> >
> > After your patch:
> >
> >   [*] BTF: io_uring_bpf_ops=3D111141, value_type=3D83925 (size=3D128)
> >   [*] layout: data_off=3D64 loop_step=3D0 ring_fd=3D8
> >   [*] reusable ring_fd =3D 200
> >   [+] L1 installed map1 on ring A (fd 200)
> >   [*] link M2 while ring A busy: -1 (Device or resource busy)
> >   [+] L2 installed map1 on ring B (fd 200 reused)
> >   [*] link M2 while ring B busy: -1 (Device or resource busy)
> >   [*] closed old link L1
> >   [-] link M2 after closing L1: Device or resource busy
> >
> >   =3D=3D=3D=3D=3D RESULT =3D=3D=3D=3D=3D
> >   NOT VULNERABLE: closing stale link L1 did not eject ring B;
> >   link_create(M2) correctly stayed -EBUSY.
> >
> > The added ops->link field does not change the struct_ops map value layo=
ut
> > here (common at 0, data at 64, size 128, loop_step@0, ring_fd@8), so
> > userspace BTF-based setup is unaffected.
> >
> > Please feel free to add, for the final commit:
> >
> > Tested-by: Tuan Phong <phongforwork06@gmail.com>
>
> Great, thanks for testing!
>
> > -------- reproducer: f10_bpf_link_owner.c (plain text) --------
>
> Want to turn that into a liburing test case? If not, I can do that.
>
> --
> Jens Axboe

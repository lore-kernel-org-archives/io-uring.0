Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796851654;
	b=odLk6ExsuROVyrv/uRwVR7p85w5WCCPL7BY5bQe4hPYKkuWlkcNqE1zvsEz1QHhTkT6M
	 yCtsGwphidFPbmU7PGGrd2K2/R6BcQRGBIrrpUk5+n4Oi8QVIryOdnG5/f5kPL9kGj5lD
	 rIBcF0ZNYzvx2DfHq6K9yOtD3wIkMtGoJXdusFtJXjd8f6Sk+rMqC7QdprDDC54OEiekV
	 ldnZGroC04cfgzLldk2ZO1DpRAzljtVT3fpQNxuIZyzelPdGg1KQCixLwZIl8QdS9mhHG
	 UEsrZF9GfCsIkkSF54sPkQdrk38ivARgC7W7TiusSaaM6TQ9KvHuc8MS6EwvJ0gPGbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8GKgI5geKtXQGpVUkIK5q/SwRc/UpkXdQc5UreKRbU0=;
	b=ms9i6kIZrjshTVvlhKGbZpyvsi359/vqY9VMZfItxqldCMrOWmvnT1y+OQfMkcSLMTCS
	 xO9XDSTc+wXMH4lH5u6Vefcoe7TCieaA/Thg8sd2Nalsza2L9TjjR5MAqA6R81fbhEt0V
	 cIb1h47ftAEx8z4iLtkxRok98f7bOeXHMf6lyPzC2TMGOqxosrRUYFkMGGMsUx01+hkb6
	 MozYsZ8SBILJfixt0jfA1i1K5bF5KcLIQy8f2wL38myw7ZFSoKU0qvL5SanW0CnMrNo5u
	 /zsOHgmD10noYa/UDlaotrxcBZyF+EYySv2CdTll1iM8oiUz+kkbQvShvCTdt9JvP0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=awo68d23;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B64C606A329
	for <io-uring@vger.kernel.org>; Wed,  9 Dec 2026 21:27:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B64C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=awo68d23
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c5545be0390so207177066b.2
        for <io-uring@vger.kernel.org>; Wed, 09 Dec 2026 13:27:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796851652; cv=none;
        d=google.com; s=arc-20260327;
        b=Za72mMSdA52+SMTY5ftpjTqREvm2rDsDusqO6SM9oDsyOenR57T+eaJfYub76RRvFV
         R9dCt8NbWDqgpGYVNTS8N+aC41j7yi4BPN/KJnF7CTKypZTq4s1XMLYUsrhB+RUhZD7g
         N6FDXmTGSuVmtlN+tpA4g9cwiqJcoU2mn8Oc4/sdcFXchWMxZPct5nmA5sWq9QfPdM4J
         IqRyExYICPeJz4nqqIE8UTGCThqOhQ3ZIctBwls5qpk7sWAt/WIGlxy0D73/adO6U8Qm
         Ynl1dol/laHOX41N9PKCXTdvmD3Hy71Xq2qZm6xpc6Donc7w5PtC4siiZbUuh8JLRR6K
         ozsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8GKgI5geKtXQGpVUkIK5q/SwRc/UpkXdQc5UreKRbU0=;
        fh=Jtyr9rOTwkYctbdtPZ/XlZkdShaUiZS6lnK7qtXLXAM=;
        b=NYQdoBMWKfykl9lwvJKVIJAcDhnyPfEpcXg02kYb8L2SMMOw5HQ8xi4kQX5FawahIZ
         P1REki8q/l/rlDyBNxiyK5aP10HecH1nxOxzE91lRYNKqFDjHWyr1mADqZQtMCQhLE9k
         oKdERKkVCw4aMTCW7SrvSjNncY3Kt622iLoiZNNtxeEMviiCW/fxSa12ivpn+Wrx1bg+
         tQOxrU+qQPh5fZr0723r4mL7dFG1RMFTZQiTJL9NRgg12SjyJxdeHvux+1hqJSIqAHLr
         V3Y+yag9c7cxsm/v6aoQNxBXKE103X2ji99a2kaAov0kUePx/r7SXcAW3pDRAJXTurZm
         mRNg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796851652; x=1797456452; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8GKgI5geKtXQGpVUkIK5q/SwRc/UpkXdQc5UreKRbU0=;
        b=awo68d23DioApyIzeQQKANPAroLQbXfinc0z9Ws5mpQw6aZCYHcaurRu/x37LNRdIz
         0/+ydaRR0amLzgs3c0fe8AT3sp10+1nXTqotbh3Z1GBmVJpcqHCnQkkRHN1uxNflbkUy
         HJGejxYH6C5PB/KuNcRygFXLGCxWF7U2LopQM8VirGOua4yW3H0YPdRsDc9kX920pe7T
         +/VyjCT0JBFJlc0Lh26MS89kYaeljlCJZP0nRERtfb3ddd/gdgETrDRfVLFPyyYOpxdv
         lmaYWYyhLN7Lsr6pEQyKWG8zhvQxY7qFw40hdZJItXYZ+YEX3rtNjo1cqHjjkbUJW85t
         VD2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796851652; x=1797456452;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8GKgI5geKtXQGpVUkIK5q/SwRc/UpkXdQc5UreKRbU0=;
        b=XHOLXz9JZWBTdZzzJcOAKxWGZs39Ka1HtyclGB2a5GE6I5eWLr42bhWK2Ux4QT2uw1
         TilVUhOXmpDk3kneme1kShzTfVOMniKiXwjEiNYdLwbVRe8vjQAdBRMGsN7lJfHDsgQ6
         EMup1iEYWpx9KSihTd0YAlxJwhd3R8IJz7KOAvhcpjkUVy+k6lxZCyil1O4a6Wero3Oc
         2miNyDeRZDVORrDjJpHIEtAshdSG0peXvU6MbYXaub10wavR1WFUg2390y3wN3Iuvvpx
         S0SP1PBcbc11f94ii701OLaJrFHDUQ6//p44qlRbvJXYnb5RWMIWzq+T3YlYftPjqjHu
         TGjw==
X-Forwarded-Encrypted: i=1; AL+hErHynlAf2ee1aqgQ8QAmh+w6tft08pXX7NiMbt+DRnR6Z4M6u791uIQMv+32GyMSuDbOTElu2RfiNw==@vger.kernel.org
X-Gm-Message-State: APuU4Z90/+SwIDNQCa/xesmCfU0buGvXpTw9uo0g6bypjE1zAVFuDvdZ
	5+3X1GDJm1p2jktguRg7aAddYg50+ayqT6I37pK1a2QEzuKEC/Z8csb9/mI9lVjZY0wgV/QaS2K
	d8O7fVkV10gStBIzvGdKT1PY0I9QfCzePaQNvrFRE
X-Gm-Gg: AZFdTZeeVuwrlDo3Fr20+pkSl8bQtOWQHxxGr/UI2H1THlTwG4kiWxgCUivjSm2XYm6
	s9Ri+1RNBdhOs+VCqTuj53WrVldXdvTHnILHb/jFBFDrXVBQxFfUdb5Fl2l9XXzCB0qhgT60apQ
	LC59ebPCdfJiL7sT3cegek+ro0EFjUi8N8HT56kH10NLO8Ha3WUHxpNkNzUddbGNXJ9MFYoyfK+
	2BilFCK3//Y1OFVyn+9uNCy6W9+HsIYkmz7XY695ob/ABu8V9Lzg4Z9nJkYTT3tw1SWtlzQxUb6
	vB9eDixtm9BwSAFr/yug+L4b2f37S6y8H8Q6kQgk7zgl+WzgXOMQL+W8v2xKoUskLNhINVnBFRm
	Hovop0eCoX//7CGbK1iZSeLT+OlF2+i4Yagf4xkxy0OsKZaINyV9dgO3HDVgFUQ5uQY7II0vO95
	lj2K/QPSb3y1DmKYfohrpWIdTgKrzlCWV3/HHx868mx7F7s5kZYWrNXx6WRiPdklw3VRNJ3qbgG
	cNFTm8c43vpbjrIlbsUgHZbRPNB3nAnxgKPepgD34Y3WKPJtDly
X-Received: by 2002:a17:906:ee8a:b0:c50:95a4:d2d9 with SMTP id
 a640c23a62f3a-c5596706b9bmr321341666b.49.1796851651546; Wed, 09 Dec 2026
 13:27:31 -0800 (PST)
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209163830.476066-4-jthoughton@google.com>
 <bebae30ad1c86873b94ff81f011ae4da1a01773077e26f3f6c1389be73d16dac@mail.kernel.org>
 <CADrL8HXptMk8uP4CBD2fjOuMXxNxQBx0+9vQ_WuUC1X=UkaAuw@mail.gmail.com> <DNGI0HTHQOYH.126408EK6MJP9@gmail.com>
In-Reply-To: <DNGI0HTHQOYH.126408EK6MJP9@gmail.com>
From: James Houghton <jthoughton@google.com>
Date: Wed, 9 Dec 2026 16:26:54 -0500
X-Gm-Features: Aa3M54qiLkTTC_9kb1WwB_oOUDxHOLXcV6ADhg42TOZY_4Qzc67bGggvyeKPowo
Message-ID: <CADrL8HXs11TPmjPMoACAgwJ4x=3fFQF6fxJ7ZZJH5+Hke2jLXg@mail.gmail.com>
Subject: Re: [PATCH v3 3/9] bpf: Fail sleepable user copy helpers when
 current->mm is NULL
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: bot+bpf-ci@kernel.org, akpm@linux-foundation.org, viro@zeniv.linux.org.uk, 
	arnd@arndb.de, seanjc@google.com, pbonzini@redhat.com, jmattson@google.com, 
	axboe@kernel.dk, chleroy@kernel.org, david.laight.linux@gmail.com, 
	david@kernel.org, chris@zankel.net, jcmvbkbc@gmail.com, dinguyen@kernel.org, 
	schuster.simon@siemens-energy.com, dsterba@suse.com, daniel@iogearbox.net, 
	andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, kpsingh@kernel.org, 
	matt@bobrowski.net, peterz@infradead.org, mingo@redhat.com, acme@kernel.org, 
	namhyung@kernel.org, rostedt@goodmis.org, mhiramat@kernel.org, 
	linux-mm@kvack.org, linux-fsdevel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, io-uring@vger.kernel.org, 
	stable@vger.kernel.org, martin.lau@kernel.org, yonghong.song@linux.dev, 
	mason@kernel.org, ihor.solodrai@linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 3:52=E2=80=AFPM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Wed, Dec 09, 2026 at 11:02 AM James Houghton <jthoughton@google.com> w=
rote:
> > Thanks, yeah this is a good catch. I'm not sure if changing the return
> > value in this edge case is a genuine problem, but I'll add `size =3D=3D=
 0`
> > checks (two of them) in v4 anyway, unless someone tells me not to.
>
> Pls stop acting over every bot comment :(
> -EFAULT is fine.

Okay, I'll keep it as it was, thanks Alexei. I figured this Sashiko
feedback was pretty unimportant, heh... I'll try not to be overly
accepting of its suggestions.

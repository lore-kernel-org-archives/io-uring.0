Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796233532;
	b=LQbsrByVNUAr6M5gXa3HoNiodqfsDxdj85Oo5ZyfyYMW5xAVJUwvbBtNvfZxZnY/d1Cv
	 wxD841tmhnSDdRfz5oNCDSSx47Jlxhsl3XfQx5CB1UzAIeNpP0C0rXD+H3Vpd7+RPYZ4k
	 QpCAYYs15jnv9zJ6yNHQ2jvFZmkrI1WT6mEQ5kQEo7tgOHdQpfHuwBD9EHN6JlsZSxvvg
	 b9gK3WjqxdelgH4uW4r4dd8TYIOTV9cF1tSIAXSpNhTvAI/zgrKDpnsXK39uIm53nj27N
	 oqBzoeD/qywgFzEnRBYmXj9KnPzBN5VQXwYD3bLHre4mu/zSNRHvB/Vm2jQXtXVjYvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796233532;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=/HCnfct9IyxqDpBPd74+CXnE4R6N3C8fwGo026I2bCI=;
	b=pPMLZIIr7yHdOKHGjV3A2e81YbVJkXVe0gf+KP3ADlMv2Q/6axI/WVitZdbJitxckLQQ
	 L1JtEaktj5ATRCj5eQnXCpBLcHVLCeJkh5g/TMkBIx4dBWRCYCZci8486IJt2yJXDRfW3
	 HsDSgHXkmCW9jSnKAXBPSvx6vU5DJBR28kBRmop9oiLC5xpUWj+s0KS+4mfDmsu0OrAX8
	 r4sbeBzYTZscnNMfJp2o7FRh3IRmnLrla4132B7RNb+yxo57FVtyDPbJklc58hHwgCyj+
	 /zma/vRc8m8njqeiITDYvGwJrVopFjEBWXT98VRIDEF/D3Kfn6MvPvLvRlWANmz1aNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o7BaYnKR;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B40C7606A322
	for <io-uring@vger.kernel.org>; Wed,  2 Dec 2026 17:45:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B40C7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o7BaYnKR
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so116244065e9.0
        for <io-uring@vger.kernel.org>; Wed, 02 Dec 2026 09:45:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796233530; x=1796838330; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/HCnfct9IyxqDpBPd74+CXnE4R6N3C8fwGo026I2bCI=;
        b=o7BaYnKRZZ72fVSyIWGcPWaF4J6rloFtaDmVtUzJAyCBu+NZqdmb63FP5LnuTz+6cQ
         BDmOoTxZaMdRdUgf1X5QiXfNOE88W6GHKfzAnKaX/LXGo1zXgOSR64PVmu0D2I9eBL+Z
         ALnXm6GwWsUZ7DXy5hzPkG/I1X+EtpGXefLapSBQaRvKhSCY/z/Rba7zrWTKU1SbQ4Ix
         mMFDtJI2ujb0lCPBYUIXNz2PwGo3zGj6+VpELiHz3D3ae7jHJDevxTgFe/6gBxAbFl6s
         V2+4VVD3eC29uUKq0GRF3y+7v84dpO7PjYyprU3XyNpE7zoPu8K4ygDQxkZLC4vtM5u/
         v0SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796233530; x=1796838330;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/HCnfct9IyxqDpBPd74+CXnE4R6N3C8fwGo026I2bCI=;
        b=orH0ZmOzFwfZgT8SYdjgJ80wHR+mY2N3j12QrI1cX6t99P7Y8r3gD1S0uoVRCDEJ4/
         HfKjpM4d+jOWmgDCvPU4/Ih5eX6amSCHUsvyK0DRPtHV7tyU4E2IUu18CArNR/tGbIrx
         0KZIVq4BWK1UOJ2ZVhrrJj16dardKPjq9vFFxz0VGRfr0Mn6wXh1wInTNBPAdadzG1P/
         krdqE4bEh4PxWDEMcTmY3k2HNTZwu6ZYPGslZrr/HLkxVGTfng+U3dM2RsGOR9V7Jq0/
         gBGG3IY6EbxSY1CTexJ/n+ZCdYIdZTpgDIjXH2BqBklOtLQiuq+JN3QbCaqZuXjCM+Ur
         mcqw==
X-Forwarded-Encrypted: i=1; AL+hErEOS9lTt8wuOdIH/sxZbgkrXHd9FFNMkb0B8hbPjYeSfQbIyY7SX06yHzpuGtskqdSjy2CYJZsD9A==@vger.kernel.org
X-Gm-Message-State: APuU4Z+xcBKUnpd//GL7k0m/1OkfAs3h/TdTC0QtOEqLaDJJQ+HTrH5f
	99OLb2BCvj9GRzljdAj3E1pNnLCRhfGwMnGmOvxrezzJ7DuAqWC02kfi
X-Gm-Gg: AZFdTZfLMk3nHmuNpyCa3TdO1OFnjrQ+ySoihrG8h9K7q7RoBB2K3ANlOVx2+veo4xM
	hnKZphm9KQVwM1N2FLBpQt6idDlrH+Xbx+uwj/eA6Z46PSjz9kShkX8wx4DkFKJQL21CHDkDdCs
	st5csUcaxIoFbOCKugo2el9uNWM91sD8WSLvbnfJJ7hb3IK2laPUVSiM8Sk4Rle24N/srk3xyzg
	DZVk+eCmrIK4UEiIpUm4E13Ikn5syo36VoL3tfGxyqV5plkozvS+RcoqDPF0xPuTyaJ4cQnguQP
	U1j502K5Fs203q0GjSH96CZ7JCb2qZIfsABsR0fouZw8wY/KoyYbMvpoXB6WlGgyPUcD5QpTde6
	l4Bp6TzDSdJdKfpoN+1v3z/NjwElJoLBocKOIdow0N140KbvuyT9abK/hpWLkGcNm/B+WNRMP6J
	BaeW1G3RTpkmkZu9uENFXxMc6/p9SxQokmBKU8rFAWfCA4MIspW/TcSVOHyo7lVFelzugrBjT8P
	CgeKgJ8AENoYGCQd1D7KWOUFUACjweYGT4TQeAryn/cUfDLpCWwevRalBeLYZWHNsb8SzUvN5BL
	gHnX59nqMttg4/Sroyo5x5NRMRCF7k+kV2lZWLcGaPrvWC8TBo79ULQDSjda+rh7
X-Received: by 2002:a05:600c:4504:b0:4a1:9078:911 with SMTP id 5b1f17b1804b1-4bb888284d7mr841005575e9.31.1796233530119;
        Wed, 02 Dec 2026 09:45:30 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0032c82sm4056485e9.1.2026.12.02.09.45.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 09:45:29 -0800 (PST)
Date: Wed, 2 Dec 2026 17:45:28 +0000
From: David Laight <david.laight.linux@gmail.com>
To: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: James Houghton <jthoughton@google.com>, Andrew Morton
 <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, Arnd
 Bergmann <arnd@arndb.de>, Sean Christopherson <seanjc@google.com>, Paolo
 Bonzini <pbonzini@redhat.com>, Jim Mattson <jmattson@google.com>, Jens
 Axboe <axboe@kernel.dk>, David Hildenbrand <david@kernel.org>, Thomas
 Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov
 <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert
 Ou <aou@eecs.berkeley.edu>, Madhavan Srinivasan <maddy@linux.ibm.com>,
 Chris Zankel <chris@zankel.net>, Max Filippov <jcmvbkbc@gmail.com>, Dinh
 Nguyen <dinguyen@kernel.org>, Simon Schuster
 <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann
 <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Eduard
 Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 KP Singh <kpsingh@kernel.org>, Matt Bobrowski <matt@bobrowski.net>, Peter
 Zijlstra <peterz@infradead.org>, Arnaldo Carvalho de Melo
 <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Steven Rostedt
 <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>,
 linux-mm@kvack.org, linux-arch@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org,
 linux-btrfs@vger.kernel.org, bpf@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org,
 linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org,
 kvm@vger.kernel.org, io-uring@vger.kernel.org
Subject: Re: [PATCH v2 12/12] uaccess: Refuse and warn on unchecked user
 accesses without an mm
Message-ID: <20261202174528.6b8c9ee5@pumpkin>
In-Reply-To: <aefad044-af59-4c91-8b38-89237392ef64@kernel.org>
References: <20261202023920.595207-1-jthoughton@google.com>
	<20261202023920.595207-13-jthoughton@google.com>
	<aefad044-af59-4c91-8b38-89237392ef64@kernel.org>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Wed, 2 Dec 2026 17:10:38 +0100
"Christophe Leroy (CS GROUP)" <chleroy@kernel.org> wrote:

> Le 02/12/2026 =C3=A0 03:39, James Houghton a =C3=A9crit=C2=A0:
> > __copy_{from,to}_user() and __copy_{from,to}_user_inatomic() don't call
> > access_ok(): they rely on the caller having called it earlier. That
> > earlier check may have happened in a different context, e.g. KVM checks
> > a guest's memory slots when they are set up, and then accesses them
> > through __copy_{from,to}_user() from whichever task happens to run the
> > vCPU, or to tear down the VM. So the check in access_ok() doesn't cover
> > these accesses.
> >=20
> > Add uaccess_should_fail(), which combines the NULL current->mm check
> > with the existing should_fail_usercopy() fault injection, and use it in
> > place of should_fail_usercopy() in __copy_{from,to}_user() and
> > __copy_to_user_inatomic(). __copy_from_user_inatomic() never called
> > should_fail_usercopy(), so only add the NULL mm check there, rather than
> > start injecting failures that some of its callers don't expect, e.g.
> > __wp_page_copy_user() warns if the copy fails twice.
> >  =20
>=20
> Instead, shouldn't we try to get rid of this unchecked user accesses=20
> completely ? Linus started already to try and get rid of __get_user()=20
> and __put_user() completely. Shouldn't we continue in that direction ?

That and the abuse of those functions for accesses to 'dodgy' pointers
to kernel memory.
I think bpf does some, if the pointers are dodgy then what you read is
garbage and IMHO you shouldn't be doing it.
I think the problem is that it allows arbitrary code be added at random
places in the kernel - where nothing has checked that the types match
at all.

David

>=20
> Christophe
>=20


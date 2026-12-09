Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796843003;
	b=UL/xSaqUYMnFf/bDTH0IUp6HHkwGSf7ZFvIrztvmc6Tb2yFjDXkJ9gbXewP1cG1JYoir
	 qnzGwopJqXy6F5wjqDqC65bg32+EXsfjcNSnuXSVu8yNRG0HBYypghVLvBPirvENwrObq
	 dTvJliowQNSeVgAY/6ix04VRnHCAE8s9pvNKaeKVSW/NmVqKVbQQAchBb46nrUcSWjY7p
	 tZ8RjN/onKDDweLOyKNKdc07xWNMs8vYGcMsv58fptwMizPetOnSQJ640gnTOoY1DfrWe
	 vmoLa7sxx4ol0d3xzTJ8/x95wYxcqj3vxW7XE135hq4to5GUi56TuYryJrUDMHXK8fQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843003;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=PAvfciefYIedeHM5Olz8f6w+Vrj+W29cImXDu0pYwvQ=;
	b=y3xsgSjZSwJVrpZ8Sle28vFfkRttZZOzTERkuYTYcnQMP9K1xGd/IPmP1Yqeuv1ywSJb
	 1OcPw6BkPYPDSOkN7+pNreLG+SmWYyz0ocskm2Qp6K32AEz/zaDWSHiwYApQmAPkNvTt4
	 1oU+SBVolCPWJnVotyjETkoy9vRvJIOQBlbsB8A1aGv+M0XdPRB4JTsIZY84SlhHGFzNS
	 0fPsAH1e+jir/ACoXkZfb2iiWt+1WweqLdkSvfCkxu79iB0uUjvhv5u4DtB8SmOvf9SdL
	 Vslw7DVNkNZHU77WB/xLJZu3EpyUWohwDdIsBR7U9GrmqWX7uJ0uBbZocvDH4+zHxIg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Tv7abzqW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4597B606A687
	for <io-uring@vger.kernel.org>; Wed,  9 Dec 2026 19:03:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4597B606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Tv7abzqW
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c5552e47aa3so184761766b.3
        for <io-uring@vger.kernel.org>; Wed, 09 Dec 2026 11:03:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796842999; cv=none;
        d=google.com; s=arc-20260327;
        b=ZlxBpAH9RlbtdQcLRruzM8PRV2CpzA9KVek40/HHPes8XvGtEZ05tD/4ahLa2l62CT
         O1lVEyPve5b0RC7z1j8ORNPOBsPkpS1ypFYa9WOXqxUfwBCftTDkfQiDAATa9a8rbY3r
         0OFWUprXlq/cGxIEsWwTnU05uveDsHa4jrAGM+NIy9KroyFJJRYEWxTmc84PCr6WYzme
         MsuvADJ7vorCVC0IIn5qnT3UJntirAmac3L9NXpyIXLM4jbERhkAN50SgvW2oAidpUoL
         8QvTbp5R2jbbkc0fKlJznoDm3U7R7ERV/6nrKMoYR4GS+3pdP6MNlznpg9T8NaNUB2zJ
         M25w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=PAvfciefYIedeHM5Olz8f6w+Vrj+W29cImXDu0pYwvQ=;
        fh=UNBz6kORp2ykbpSmXn5wKjSaBlrU98sOxDoRdSR+gWg=;
        b=sakePqxK70DrPDF7uaJLMTZ5J2gZN6YnwjEY5+MydMSmlohysMK9YhjgBGppaJkmzP
         qnarXvhFVtC2fdynn1qxVQMGkTTfJBgG5WoxbdnFShtg9zFWFYE0d9dhNkLzX1dbLJz3
         GpkjHjSBt5baAYP27glNSSocnnAK9mhbhGXrhPdNywgDuXOCDE+vpbF88ARm5fAt1fEz
         d0rm6/NS1yMmeaPI24iQH/mhS69gnpDGqzcQ9d/k98wk+rDoRfv5DcQLbPK4ekSk/7Cu
         k8afOkAtnj0xk2MTPdnJ11HTzCwEW7RosN1Bed1GYOYFaSs4yWkmqOtATZJ7hn9ucOMg
         GrDQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796842999; x=1797447799; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PAvfciefYIedeHM5Olz8f6w+Vrj+W29cImXDu0pYwvQ=;
        b=Tv7abzqW9QSqKfNodX4s5PqblU5qrgN44yzORq2xS1+YMBLLK6/IwX3e+LKCK9rh7i
         1wnuaELYKOTdZ/j/NfooMYJENjKvYsg+e3gsfSjnGLxRyIyd6ZjeaR2KRUGXKZB3BI4t
         opQnUx8bCS9sRIWCa/QQgPg7f0kp/z+hDdqzceu0XimN1SjOT3h7zIawUBPv4wnd/LPv
         VSLfQNKGNWDm0aoz8jsSUWq/aXh/el+jNTyWMQSHk8J6P+G6q/hlmmFQ9j47VlhMMdCA
         jH+7MSetn8vnR8FovM6w1HwVQyPCBiogErBmVXS3gaNqMN1GoC1IDh6Il2FrHYe6XckH
         kflQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796842999; x=1797447799;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PAvfciefYIedeHM5Olz8f6w+Vrj+W29cImXDu0pYwvQ=;
        b=2qkE7o5Atm1NHYPNMEBpvBdRQca3HJmhVmlU1EEjtKVcQZwbcbi59IrpoESoNyVWhS
         bR5XAeZBw9W6UqLnWCN29FgubKWo1kTdK3i4vQ7z7FSv7Gct7B49P5eKedIumXyKrase
         bON9kljdiTLiQZu7jN0VDOgLs5zOdFXpk1YTtkov6h7eHZQ3SohATlg14qvUAv6DHSDr
         fFwqEcIqcZ65f95bsorUcKJJGgzQDAQ+lHYfU2jUQQX3ImVgXWUXIITtpSqd/WwK4h0e
         MSMejDZyW/h8ffTyxKAGYfYvs1I6CRp0pZ9nEVsWUm1aWkc20yzlZ4RDDhHnCCYABhdR
         rueg==
X-Forwarded-Encrypted: i=1; AL+hErEP2yhNB1jfrSUUrOX/dl9l9A7TxYX+5rLKha3Yw+X1K4nzjNTuHMULCYlv5nSHWWomLV1x8TAR1A==@vger.kernel.org
X-Gm-Message-State: AB4q+uHfxsrRejRVmMIatJoKywwZhE4EZ95ldp52PqII3xylJbNdMPL4
	KEtm0RSXz5Q5T6at2M/cYRr3wwqKCfkO0wCTzGvnpxHJ3i4KHKqkYOI3WMnMyVAhsFwICPfzbAd
	QDZV2fhUJBTux9amjm8JHNbSJ3qbe+ygcxWb8lAL6
X-Gm-Gg: AZFdTZfyt0unB2xafrqS7PBeu0F6vLGIVwozI77J7VK6vH8kYKvR9iqrHqpRgUFjmTm
	Sc6PH9i5pVIENdKDcfdoYRdK9EqmInTQ2NxYL8SRrqL4AdVX0sXFvcmoxySCSBXkAw4JNMKCtyA
	a3P2RECQ6KgPDEcYTilYaRSgiywWqD4NPdB5JqAMewfHOqR4v/tQOpeusHrz0mIPAoGxsxXiJEG
	d8UAinQ6sxCAEYgGR5MJpxypXUt/cWJzZdAS0C4WO10kcFBT9GEpQ5M/uJks1EPcbxbwVOE46Cq
	tr0mUz3bGaDXDJPVj0r8tEMlll2IknhZsNO//XjKKZEGkOfSpZQRz+HaE/qO5LwDXNuj3hUsDI3
	jX4akh1gy9aJ+Y6A7ipnKQBmRZ2aU9QsY0HH1YvP6vUJzx2izlaRPTF2zFTLxowvvM9Zu/AuVqr
	BJanH1gtQrK3gwcgVXjBzPHSN60X24eAJEPLHl4xBmIuu4syUvM7vAwiySwi36mGM2yW381seEV
	NS9IBDUpaLx/j1Is6A5UB5wbY1185rBzA==
X-Received: by 2002:a17:907:b043:20b0:c51:982e:28be with SMTP id
 a640c23a62f3a-c55963df8bemr236530966b.26.1796842998136; Wed, 09 Dec 2026
 11:03:18 -0800 (PST)
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209163830.476066-4-jthoughton@google.com> <bebae30ad1c86873b94ff81f011ae4da1a01773077e26f3f6c1389be73d16dac@mail.kernel.org>
In-Reply-To: <bebae30ad1c86873b94ff81f011ae4da1a01773077e26f3f6c1389be73d16dac@mail.kernel.org>
From: James Houghton <jthoughton@google.com>
Date: Wed, 9 Dec 2026 14:02:40 -0500
X-Gm-Features: Aa3M54oAArMCboOP1iOnHEa9FfWRA8TGj7a28hHROvnQdag5DVkE3eHKrePNavU
Message-ID: <CADrL8HXptMk8uP4CBD2fjOuMXxNxQBx0+9vQ_WuUC1X=UkaAuw@mail.gmail.com>
Subject: Re: [PATCH v3 3/9] bpf: Fail sleepable user copy helpers when
 current->mm is NULL
To: bot+bpf-ci@kernel.org
Cc: akpm@linux-foundation.org, viro@zeniv.linux.org.uk, arnd@arndb.de, 
	seanjc@google.com, pbonzini@redhat.com, jmattson@google.com, axboe@kernel.dk, 
	chleroy@kernel.org, david.laight.linux@gmail.com, david@kernel.org, 
	chris@zankel.net, jcmvbkbc@gmail.com, dinguyen@kernel.org, 
	schuster.simon@siemens-energy.com, dsterba@suse.com, ast@kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, 
	kpsingh@kernel.org, matt@bobrowski.net, peterz@infradead.org, 
	mingo@redhat.com, acme@kernel.org, namhyung@kernel.org, rostedt@goodmis.org, 
	mhiramat@kernel.org, linux-mm@kvack.org, linux-fsdevel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, io-uring@vger.kernel.org, 
	stable@vger.kernel.org, martin.lau@kernel.org, yonghong.song@linux.dev, 
	mason@kernel.org, ihor.solodrai@linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 12:17=E2=80=AFPM <bot+bpf-ci@kernel.org> wrote:
>
> > bpf: Fail sleepable user copy helpers when current->mm is NULL
>
> TL;DR: Behaviour question: with current->mm NULL, bpf_copy_from_user() an=
d the
> dynptr variant may now return -EFAULT for zero-length copies instead of 0=
,
> unlike the _str and task variants. Not memory unsafety, but the patch is =
Cc:
> stable.
>
> > diff --git a/kernel/bpf/helpers.c b/kernel/bpf/helpers.c
> > --- a/kernel/bpf/helpers.c
> > +++ b/kernel/bpf/helpers.c
>
> [ ... ]
>
> > @@ -664,7 +664,11 @@ const struct bpf_func_proto bpf_event_output_data_=
proto =3D  {
> >  BPF_CALL_3(bpf_copy_from_user, void *, dst, u32, size,
> >          const void __user *, user_ptr)
> >  {
> > -     int ret =3D copy_from_user(dst, user_ptr, size);
> > +     int ret =3D -EFAULT;
> > +
> > +     /* Sleepable programs may run without an mm, e.g. on kernel threa=
ds. */
> > +     if (likely(current->mm))
> > +             ret =3D copy_from_user(dst, user_ptr, size);
> >
> >       if (unlikely(ret)) {
> >               memset(dst, 0, size);
>
> Does this change the result of a zero-length copy when current->mm is NUL=
L?
>
> bpf_copy_from_user_proto declares the size argument as ARG_MEM_SIZE_OR_ZE=
RO,
> so the verifier accepts size =3D=3D 0.  Before this patch, a call such as
> bpf_copy_from_user(dst, 0, ptr) from a bpf_wq callback running in a kwork=
er
> reached copy_from_user(dst, ptr, 0), which returns 0.  Now ret stays
> -EFAULT and the helper returns -EFAULT.
>
> The dynptr path behaves the same way:
>
> kernel/trace/bpf_trace.c:copy_user_data_sleepable() {
>     if (!tsk) { /* Read from the current task */
>         if (unlikely(!current->mm))
>             return -EFAULT;
>     ...
> }
>
> so bpf_copy_from_user_dynptr(dptr, off, 0, ptr) now returns -EFAULT witho=
ut
> an mm, even though bpf_dynptr_slice_rdwr(dptr, off, NULL, 0) hands back a
> slice and the copy size is 0.
>
> The zero-length result now depends on which variant is called:
>
> - bpf_copy_from_user_str() checks "if (unlikely(!dst__sz)) return 0;"
>   before the new mm check.
> - copy_user_str_sleepable() checks "if (unlikely(size =3D=3D 0)) return 0=
;"
>   before its new branch.
> - bpf_copy_from_user_task() returns 0 for !size before it looks at the mm=
.
> - The tsk branch of copy_user_data_sleepable() returns 0 for size 0
>   without an mm, because access_process_vm() returns 0, which equals
>   size.
>
> This is an edge-case change in the return value, not memory unsafety, but
> the patch is Cc: stable.  Would it make sense to do the size =3D=3D 0 ear=
ly
> return before the mm check in these two places?  That would keep the old
> result for them, and it would also avoid the warning that the later uacce=
ss
> patch in this series would trigger if a zero-length copy reached
> copy_from_user() without an mm:
>
> ba06d4e01a1a ("uaccess: Refuse and warn on user copies when current->mm i=
s NULL")
>
> No later commit in the range 322f85d41002..1efb8e5831e0 changes this.

Thanks, yeah this is a good catch. I'm not sure if changing the return
value in this edge case is a genuine problem, but I'll add `size =3D=3D 0`
checks (two of them) in v4 anyway, unless someone tells me not to.

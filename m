Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798861327;
	b=hcbXYo3DkBgvWaXy36tcQOD7lc51gszbBmSqE4vvoQIRTvKajJiTovVYZ5+0eIbXtwNx
	 qka2R1B2/ouZojrBWdw8JlNHuRJ8po6fMvedzMq4rqgimdYbSOifYOELpiqxIc623W8Tc
	 51PKE7SntfY6FBlCBeiEQG7QiPSeNP7yRFdsfia1XcKuCsz93iORD/u0eguY/OuaiMHdw
	 0GuqSzDLGEayFRvK6JObfqfNds/HPY+tSEKX3CGZjfOhPfZup2+tDA1aPWldB2V4nEvI9
	 XGKc42LjpYzeYyj0emgGuybVUZau7PNVWYkTt+fVmfioDeH7xeI3EKBCnnJu0WvkGNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798861327;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=A3ZHXqX94rDkry1XWpkOM2Vk1Aw71N1LhxX9Z3N/prM=;
	b=zOzM0Y4EjR+MHONRlshUMlgG7cddR7ud8T1Wtk8DWs1tgbZns0ujvp6KDnfFoDZjD0mk
	 t7jk39Is8Zph3RYUWAQztiSOcunKHafnLcADmLGSq9nwzil4X0cObpaT09B49eGmCLHxq
	 204pq4NB5wK7TPhzCaoZzqQIhinv9fVNKy7zejT3YtyFOaX0iYOQVWhmHcX4slFOfcZ2N
	 LGYAtoS0COiUcRQnwgN4xmvv/FdVzKS1ZHCWLBtzyzpFdkgOr+bF2k5m9TjUJKsVypo1F
	 HpMAsfYNWdkQIIsoTa2Hipomux2DiEZS6Pj1Z5Du40X7MkK8V3/hMCm2uoRbnrrtFRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N+XsradM;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD128606A31F
	for <io-uring@vger.kernel.org>; Sat,  2 Jan 2027 03:42:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD128606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N+XsradM
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f8418cf993so34179055ad.0
        for <io-uring@vger.kernel.org>; Fri, 01 Jan 2027 19:42:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798861326; x=1799466126; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A3ZHXqX94rDkry1XWpkOM2Vk1Aw71N1LhxX9Z3N/prM=;
        b=N+XsradMrqEqRDFN46DlzGui0rT3xXUEtufvlvEFaQvIwFvREMNif74k7UFn3vJI8D
         t9aZoQgdyPankottHsSZyixfhx2VPvPCO58BwbWm4DnUM5x9Jrial4DWp67uspRi8NTx
         pzNjQLRvlTfKiBWq+hUQ+QMqtKuEoIrHCbnFjKbXySwiiGK69dyAPKgkEntA2tZRC0wc
         CDsJ76CezJiKISCiwt5G1gy/k5PXo5nWCjjanwo00QU763PbdwYAW2fayY/GFG86q7xK
         Nafx+1+x0UfKJz0Pp1B8rvwiH3Vh0zOxPxNBnr8l+A7FOJhTuVk65o1ms5ozFy0TGCSv
         zq0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798861326; x=1799466126;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A3ZHXqX94rDkry1XWpkOM2Vk1Aw71N1LhxX9Z3N/prM=;
        b=Zho2D/uYi/w09VH0zNQqC5u0IGr3IxqLXcOKDp1uC0GL5pXj77CJt/Cr4GmF8Y3Pl9
         Sx63TcWKLUNVzNbHo/m5UhoIyqBObTJsIHRTowkk/sa3vaqyAMtpKAmIDn/1UCGS3GfM
         NaG6IwWA4yk88ZRvc5ULRkPLMJXcv7o4sPuTz1+EJR/McRWnruirTEaaMmQJSYPqbHVH
         WAbICNxOKwHGoX+2LkjQg++FqLbGb35xFASmurcVRm47DpPTBfbps8nOMO9VgRpsf7DN
         zYqo/DtHoDeM6TSrULwU0v3G2RS47I6WWZfdjTJV820Pm1O1TtClaTh7ulK303ZiDJDS
         TtAQ==
X-Gm-Message-State: AB4q+uEins6Kb0kcdCDN/fJwEt5qFjhEShQ65uELUUtPWNS3mA80hWFn
	yFzvux4bFg6R8nAig3bG/o9oDe91DC811NhY7t9sovE9gSfiUK1qXqM=
X-Gm-Gg: AZFdTZdJ9c2mvWm/b7kblfwttkcem4+IL5kLLoBnt5iZzZM5p64ihD1c2GYOf3dc3V3
	GyzpqMLhD2rxx6Eiq3zIhWJxp75VVncfbHBaTNHN3mXpLMPhjWBh7mt2AzOpba6Ikym46QBxDCG
	/lXe8sXpguHYGwDUDx8JlCd7Z3eaUI8AnVUtaj97oXRHbEclafis/MEC2yiS/zbfXFmWSG7ZHui
	nTd7Dnfpth0nqoDzxphBXbJN9TEk6ptDujkBFWG6EMw2f3eYGxV+cg6ltYJMhkpwdlC/2mVWXbb
	o8Kfj/3VQP+2d8x2O4dUIfWnNuk7CKBmcPw5++dnaocHWVpSOGVIONGqCBDKjS+3Me+rKyWkxck
	6OrM5dMlVg0FPP9IEMtoXiRa/AnQA6vpRkOLxHidC6AQ0jKnfxI1vL/p/F9ikaDGHoyUU4xjdDf
	zABKdfERARC79qti5cpNYcDirT88Q0x2YESJTXsmUPF73B/Q/t+nm7KIK/Gzucf0gEzxu3P8J4F
	WNVYYeT14U+9j8GZ64cT+OJEHHxb0Fydzw5um+5Ktck6+jXXfjmNwWFCAk4YGkMSYJNqU1VYSL0
	nedhfarkVY49pqFFG0OAv/EhXLbtHyrVdKPLdzJMeEhmfOIU4MKqKA45AjBOB++tWKesuoiWn9y
	GJekfe+SRqzsDpbt3
X-Received: by 2002:a17:903:4405:b0:2f5:595d:d3fa with SMTP id d9443c01a7336-2f77232129bmr243146465ad.33.1798861326022;
        Fri, 01 Jan 2027 19:42:06 -0800 (PST)
Received: from localhost.localdomain ([103.175.98.14])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7c6e22920sm158844555ad.22.2027.01.01.19.42.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 19:42:05 -0800 (PST)
From: dangyuyan <dangyuyan0427@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	Pavel Begunkov <asml.silence@gmail.com>
Cc: io-uring@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuyan Dang <dangyuyan0427@gmail.com>
Subject: [PATCH] io_uring/mock_file: do not queue async hrtimer for synchronous kiocbs
Date: Sat,  2 Jan 2027 11:41:51 +0800
Message-Id: <20270102034151.1277-1-dangyuyan0427@gmail.com>
X-Mailer: git-send-email 2.39.2.windows.1
In-Reply-To: <20270101030125.77-1-dangyuyan0427@gmail.com>
References: <20270101030125.77-1-dangyuyan0427@gmail.com>
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Yuyan Dang <dangyuyan0427@gmail.com>

io_mock_read_iter() and io_mock_write_iter() call io_mock_delay_rw()
whenever mf->rw_delay_ns is non-zero without checking is_sync_kiocb(iocb).

When userspace performs a synchronous read()/write() on a mock file with
rw_delay_ns > 0, new_sync_read()/new_sync_write() passes an on-stack
struct kiocb with ki_complete == NULL. io_mock_delay_rw() arms an hrtimer
referencing that on-stack kiocb and returns -EIOCBQUEUED, which hits
BUG_ON(ret == -EIOCBQUEUED) in fs/read_write.c and then triggers a hard-IRQ
NULL function pointer dereference (and stack UAF) when
io_mock_rw_timer_expired() invokes iocb->ki_complete().

Complete synchronous kiocbs inline in io_mock_read_iter() and
io_mock_write_iter() instead of arming the async delay timer.

Fixes: 0c98a44329c1 ("io_uring/mock: support for async read/write")
Link: https://lore.kernel.org/io-uring/20270101030125.77-1-dangyuyan0427@gmail.com/
Signed-off-by: Yuyan Dang <dangyuyan0427@gmail.com>
---
 io_uring/mock_file.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/io_uring/mock_file.c b/io_uring/mock_file.c
index b318ed697998..d4ea46b59e16 100644
--- a/io_uring/mock_file.c
+++ b/io_uring/mock_file.c
@@ -137,7 +137,7 @@ static ssize_t io_mock_read_iter(struct kiocb *iocb, struct iov_iter *to)
 	if (iocb->ki_pos + len > mf->size)
 		return -EINVAL;
 	nr_zeroed = iov_iter_zero(len, to);
-	if (!mf->rw_delay_ns || nr_zeroed != len)
+	if (!mf->rw_delay_ns || nr_zeroed != len || is_sync_kiocb(iocb))
 		return nr_zeroed;
 
 	return io_mock_delay_rw(iocb, len);
@@ -150,7 +150,7 @@ static ssize_t io_mock_write_iter(struct kiocb *iocb, struct iov_iter *from)
 
 	if (iocb->ki_pos + len > mf->size)
 		return -EINVAL;
-	if (!mf->rw_delay_ns) {
+	if (!mf->rw_delay_ns || is_sync_kiocb(iocb)) {
 		iov_iter_advance(from, len);
 		return len;
 	}
-- 
2.34.1


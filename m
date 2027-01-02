Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798886122;
	b=qwdWJZD7kbKi2WUtrRHp8Jxyqs5eq+AxXOuFAPszJeqbUyOo+Ph81u4RzK7SePjkZPUt
	 TNmNfF++jiRWxwrAngemFtwRSawuDnEsNWqG7jkxmVvQ/xyC7SqFZusAGpl5eb5ZikX+y
	 6NKoN/UtjcwpsCVFJM1HsxQWjnc1DDazmiwbiPsksD8840Kk0D9P8d4m14UKUHcJZpMA+
	 uqRB8mM+W/1eOAU5sLEwgbjLEqWOpEI6JBFx+Px1Nqh76HvhBqyVw4NHdF0Sv8Gq7Za7T
	 ekgUEv9ab5bggOtOzWK1eOXL5dFpLT1BKq1wJM3fbpShgNV8vw4xq/NoXxRcVdgLgng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798886122;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=xcEG6IuwISUjS886Ed2bTPTPiu/R4Y/r5b1YJX8BYBY=;
	b=KulQGltk0Xt8XP3Fpv2BaT1zm6OQdRy5zMnsOV9pXHoQFrulUAAqn0TbDb1MvpfJrU8q
	 7rPmZY2/b8crDnjSV3QNI0vR2kL9INpcLS89ubI+Ulqn5mcjkeXTJDD1I2MYsjsAPRYYL
	 ga40HAINsp4G4cWNY8AbCbn7fP4QO7QrkUy+OMX64jpIs5QKPZQGBlkEiQR+lwTnUXDjr
	 PX8aKGY16a56ylbttVw+c3MjIPQpeBDiQA3H+qELoCFJ/2Mv3dNB7dv36viylRN+aTIPG
	 ZzFNuKxohrFrfiOVxC270jk2sFrXZb4s3KS+4f83KuwRpy1+uz5AriAUhUbsU1mcwtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g3a6zc0Y;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EDDF606A31F
	for <io-uring@vger.kernel.org>; Sat,  2 Jan 2027 10:35:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EDDF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g3a6zc0Y
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bdd71a0288so62583615e9.1
        for <io-uring@vger.kernel.org>; Sat, 02 Jan 2027 02:35:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798886120; x=1799490920; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xcEG6IuwISUjS886Ed2bTPTPiu/R4Y/r5b1YJX8BYBY=;
        b=g3a6zc0YQ1O2wQ7lsh4FCRnNzZEKDvosCSXd3GjPbc2OluMYegiFGcEpFFm2ZQfX8H
         V+n+Hcc4Q0MU3kiUhASYuh3JDjLDDy7NlGsWQABLtOv5K7hTiUyvCyHHNpv1wYiVyPNm
         tSLAcjvwvngnXy5zY+J5AgWe4NPwKf5p4p4dR38nlQxdL4yeHsvSkEtvYBKPrOMA0sfs
         obaY8LbA/MvABTntkZFUWNaOLwV748FrIFakFXBIEpYt/AjiumkyIbLRpX7ftv9ByvnQ
         BQ80oUugwP27V/OqkgmhRAKaGgQQf+q5C6gAIcd3bn55zJDmDd2O34MgzVkkBwm9i0YF
         qw7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798886120; x=1799490920;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xcEG6IuwISUjS886Ed2bTPTPiu/R4Y/r5b1YJX8BYBY=;
        b=h5LSsfNKFvyj6Q8ivrDqj9qfhqpynqlQqKOVw7cOnhNMlYmDr+FZbB7osYbmTlaaOW
         S+Rjbwn7Ee7PRW76hXesGS7DmYn+SKXHq2eAz88AcjJkmQOvt4U0MaseH6W8syRUpaMa
         lw1ZEdnHPlmZhS/9RkqTeD/pg3ElI4lIUF1qgUTMzZijjTOJqmGUBUhm6gJa6bOqFHfP
         /UYwsx6CKArk1rAxYsw0QIrUwXa6KpYQyaaZZn0cxZFV+eNBlhZmlwqYGczvzW5ECsaI
         yOLJdvR39nIhLOM3ZWLXwXaTGEpsw7ljw42HSMnhsmjwaef4oZFdLPgeRL6jGnYRFA+V
         q9Gg==
X-Gm-Message-State: AB4q+uFPlWjqkzVzT0gwp84RfgwqP8Tc1mzwICw1HsDLSz3e59/yFL2g
	GgbdXVHtKQNgI0UTMHPyHp5xbg3YMq3zZen7RmE8OHu+ArRoi0SM5eGEu8qyz20gJBk=
X-Gm-Gg: AZFdTZcDxqxLPcU4jYe2waTmaY7NrPHBesYHS2I+BCRHNMcRUm26GhklxVQFgcOmbga
	T6sfMyIALH3xKX8yCU3PwKD+ANpRMXR1lfv1/2BFCmiYN4XhnMHrlJP3+nrQYYcycZrAwGUPtwr
	lwnLIapH/kQeh/cOlo2f4bWrAaQL1hRZO7U6STswZEW+yM+pFO1vLadAVC66B9G3QZz2rJj146v
	2xyB4kwH1sG7/Wkap6AjdWxnojZKTvV+imJrBbgb1wocZiX6UhxjEjVoR4rgGeD1aJT5RDVj3bu
	j5Nfv9DkGdNyPiX2W9mfi1bVFR0UJJIQ4W1pKixC2DtvQSea6fGVsHGXcB2Kz5zLXhBi8eyLaGI
	pWLG3sYVrl+4y9V85n9QK4AMw7uJUAySTkep5S3zUFL9x1x3H7PT5qwP7qk0RrdpLEPlZFbLrPG
	AQl+ZunMUAKuvpgQsQzKCGxsMNoPtohi9GBOy+fVH3j3RbJkOM+qZhSYQcP4BekmDlGdrhaPRqy
	Gr7o54ubsj49ae16zij1dK1C4AiXB56Rw2v8YJaXSXm0Nel/gFDk4WxsMxIlRJFth+PigPcCaAV
	Qp3j0qq8gOW5dWvWzgHkGFmghmx2bnB/MctVPPVGG/LsTHECIyLhm1kWTDcuTKK/bFVQ8VNeI1+
	R8m2oIRi6GQVQ0Aqy5L/7xl+stwzozEHCdY4LuVFtAXo0i+uIlz3DaACb0xuJGBdBqr1t3Z7hSd
	m56G7ynAQ=
X-Received: by 2002:a05:600c:8b74:b0:4bd:c248:797a with SMTP id 5b1f17b1804b1-4bdcf88f629mr525473115e9.5.1798886120441;
        Sat, 02 Jan 2027 02:35:20 -0800 (PST)
Received: from adethya-Blade-17-2022-RZ09-0423 (cpc88293-woki8-2-0-cust111.6-2.cable.virginm.net. [82.2.64.112])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f8c51sm1112395495e9.6.2027.01.02.02.35.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 02:35:20 -0800 (PST)
From: Adethya Srinivasan <adet383@gmail.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: io-uring@vger.kernel.org,
	Josef Bacik <josef@bacik.io>
Subject: [PATCH] io_uring/wait: end min_wait if CQEs are already in the ring
Date: Sat,  2 Jan 2027 10:35:07 +0000
Message-ID: <20270102103339.f65efafed4a9-1-adet383@gmail.com>
X-Mailer: git-send-email 2.53.0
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

A wait with min_wait_usec and a longer timeout returns once min_wait has
passed if the CQ ring holds any event, including CQEs posted before the
wait started. Since commit 83cce67298ab ("io_uring/wait: no early -ETIME
if min_wait finds work"), that is no longer so if task_work is pending
when min_wait expires: io_cqring_min_timer_wakeup() wakes the task to run
it and from then on waits for a new CQE, without looking at what is in the
ring. If running the work posts nothing, the task goes back to sleep and
io_uring_enter() only returns when the full timeout expires, or when
something else is posted or a signal arrives.

This was seen on an IORING_SETUP_DEFER_TASKRUN ring, with a poll request
using IOSQE_CQE_SKIP_SUCCESS, and with a read for which the data was taken
by someone else before the retry. With a 2 second min_wait and a 20 second
timeout, the wait took 20 seconds although a CQE was ready to be reaped.

Check the ring for events first, and only do the "run the work and keep
waiting" step if there are none. With events present the wait ends at
min_wait whatever the work ends up posting, as it did before that commit.
With an empty ring and nothing posted during the wait, behaviour is
unchanged, so the case which that commit fixed stays fixed.

Found by LLM-assisted static review and reproduced in QEMU. The commit
being fixed has been backported to stable trees, so they need this too.
6.12.y and 6.18.y have this function in io_uring/io_uring.c, so the change
has to be applied there.

Fixes: 83cce67298ab ("io_uring/wait: no early -ETIME if min_wait finds work")
Cc: stable@vger.kernel.org
Signed-off-by: Adethya Srinivasan <adet383@gmail.com>
---
Tested on axboe io_uring-7.5 at 7608734c1361, x86-64 in QEMU without KVM,
with a raw syscall reproducer and checks of the nearby cases on
DEFER_TASKRUN and non-DEFER_TASKRUN rings. Not run: liburing tests, stable
kernels, real hardware.
 io_uring/wait.c | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/io_uring/wait.c b/io_uring/wait.c
index 63d10c78a18a..bd564700e19d 100644
--- a/io_uring/wait.c
+++ b/io_uring/wait.c
@@ -78,16 +78,6 @@ static enum hrtimer_restart io_cqring_min_timer_wakeup(struct hrtimer *timer)
 	if (iowq->timeout == KTIME_MAX ||
 	    ktime_compare(iowq->min_timeout, iowq->timeout) >= 0)
 		goto out_wake;
-	/*
-	 * Work we need to run. It isn't known if that is going to post a CQE,
-	 * so this isn't a timeout. Carry on with the normal one if it doesn't.
-	 */
-	if (io_has_work(ctx)) {
-		iowq->min_timeout = 0;
-		iowq->cq_tail = iowq->cq_min_tail + 1;
-		wake_up_process(iowq->wq.private);
-		return HRTIMER_NORESTART;
-	}
 	/* got events since we started waiting, min timeout is done */
 	scoped_guard(rcu) {
 		struct io_rings *rings = io_get_rings(ctx);
@@ -98,6 +88,16 @@ static enum hrtimer_restart io_cqring_min_timer_wakeup(struct hrtimer *timer)
 		if (io_cqring_events(ctx))
 			goto out_wake;
 	}
+	/*
+	 * Work we need to run. It isn't known if that is going to post a CQE,
+	 * so this isn't a timeout. Carry on with the normal one if it doesn't.
+	 */
+	if (io_has_work(ctx)) {
+		iowq->min_timeout = 0;
+		iowq->cq_tail = iowq->cq_min_tail + 1;
+		wake_up_process(iowq->wq.private);
+		return HRTIMER_NORESTART;
+	}
 	/*
 	 * If using deferred task_work running and application is waiting on
 	 * more than one request, ensure we reset it now where we are switching

base-commit: 7608734c1361e30b96e21a0d55cb599f4c7abd6a
-- 
2.43.0

